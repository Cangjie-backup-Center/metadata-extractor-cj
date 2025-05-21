/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

/**
 * Processes TIFF-formatted data, calling into client code via that {@link TiffHandler} interface.
 *
 */
public class TiffReader {
    /**
     * Processes a TIFF data sequence.
     *
     * @param reader the {@link RandomAccessReader} from which the data should be read
     * @param handler the {@link TiffHandler} that will coordinate processing and accept read values
     * @param tiffHeaderOffset the offset within <code>reader</code> at which the TIFF header starts
     * @throws TiffProcessingException if an error occurred during the processing of TIFF data that could not be
     *                                 ignored or recovered from
     * @throws IOException an error occurred while accessing the required data
     */
    public func processTiff(reader: RandomAccessReader, handler: TiffHandler, tiffHeaderOffset: Int32): Unit {
        var byteOrderIdentifier : Int16 = reader.getInt16(tiffHeaderOffset)
        if (byteOrderIdentifier == 0x4d4d) {
            reader.setMotorolaByteOrder(true)
        } else {
            if (byteOrderIdentifier == 0x4949) {
                reader.setMotorolaByteOrder(false)
            } else {
                throw TiffProcessingException("Unclear distinction between Motorola/Intel byte ordering: ${byteOrderIdentifier}")
            }
        }
        let tiffMarker : Int32 = reader.getUInt16(2 + tiffHeaderOffset)
        handler.setTiffMarker(tiffMarker)
        var firstIfdOffset : Int32 = reader.getInt32(4 + tiffHeaderOffset) + tiffHeaderOffset
        if (Int64(firstIfdOffset) >= reader.getLength() - 1) {
            handler.warn("First IFD offset is beyond the end of the TIFF data segment -- trying default offset")
            firstIfdOffset = tiffHeaderOffset + 2 + 2 + 4
        }
        let processedIfdOffsets: Set<Int32> = HashSet<Int32>()
        processIfd(handler, reader, processedIfdOffsets, firstIfdOffset, tiffHeaderOffset)
    }

    public static func processIfd(handler: TiffHandler, reader: RandomAccessReader, processedIfdOffsets: Set<Int32>, ifdOffset: Int32, tiffHeaderOffset: Int32): Unit {
        // println("${(handler as DirectoryTiffHandler).getOrThrow()._currentDirectory.getOrThrow().getClassName()}")
        var resetByteOrder: ?Bool = None
        try {
            if (processedIfdOffsets.contains(ifdOffset)) {
                return
            }
            processedIfdOffsets.add(ifdOffset)
            if (Int64(ifdOffset) >= reader.getLength() || ifdOffset < 0) {
                handler.error("Ignored IFD marked to start outside data segment")
                return
            }
            var dirTagCount:Int32 = reader.getUInt16(ifdOffset)
            if (dirTagCount > 0xFF && (dirTagCount & 0xFF) == 0) {
                resetByteOrder = reader.isMotorolaByteOrder()
                dirTagCount >>= 8
                reader.setMotorolaByteOrder(!reader.isMotorolaByteOrder())
            }
            let dirLength:Int32 = (2 + (12 * dirTagCount) + 4)
            if (Int64(dirLength + ifdOffset) > reader.getLength()) {
                handler.error("Illegally sized IFD")
                return
            }
            var invalidTiffFormatCodeCount:Int32 = 0
            for (tagNumber in 0..dirTagCount) {
                let tagOffset:Int32 = calculateTagOffset(ifdOffset, tagNumber)
                let tagId:Int32 = reader.getUInt16(tagOffset)
                let formatCode:Int32 = reader.getUInt16(tagOffset + 2)
                let format:?TiffDataFormat = TiffDataFormat.fromTiffFormatCode(formatCode)
                let componentCount: Int64 = reader.getUInt32(tagOffset + 4)
                let byteCount: Int64
                if (let Some(f) <- format) {
                    byteCount = componentCount * Int64(f.getComponentSizeBytes())
                } else {
                    let byteCountOverride:?Int64 = handler.tryCustomProcessFormat(tagId, formatCode, componentCount)
                    if (let Some(b) <- byteCountOverride) {
                        byteCount = b
                    }else{
                        handler.error("Invalid TIFF tag format code ${formatCode} for tag ${tagId}")
                        invalidTiffFormatCodeCount++
                        if (invalidTiffFormatCodeCount > 5) {
                            handler.error("Stopping processing as too many errors seen in TIFF IFD")
                            return
                        }
                        continue
                    }
                }
                let tagValueOffset: Int64
                if (byteCount > 4) {
                    let offsetVal = reader.getUInt32(tagOffset + 8)
                    if (offsetVal + byteCount > reader.getLength()) {
                        handler.error("Illegal TIFF tag pointer offset")
                        continue
                    }
                    tagValueOffset = Int64(tiffHeaderOffset) + offsetVal
                } else {
                    tagValueOffset = Int64(tagOffset + 8)
                }
                if (tagValueOffset < 0 || tagValueOffset > reader.getLength()) {
                    handler.error("Illegal TIFF tag pointer offset")
                    continue
                }
                var isIfdPointer = false
                if (byteCount == Int64(componentCount) * 4) {
                    for (i in 0..componentCount) {
                        if (handler.tryEnterSubIfd(tagId)) {
                            isIfdPointer = true
                            let subDirOffset:Int32 = tiffHeaderOffset + reader.getInt32(Int32(tagValueOffset + i * 4))
                            processIfd(handler, reader, processedIfdOffsets, subDirOffset, tiffHeaderOffset)
                        }
                    }
                }
                
                if (!isIfdPointer && 
                    let Some(v) <- handler.customProcessTag(Int32(tagValueOffset), processedIfdOffsets, tiffHeaderOffset, reader, tagId, Int32(byteCount)) &&
                    !v) {
                    // println("tagId: ${tagId} tagValueOffset: ${tagValueOffset}  componentCount: ${componentCount}  formatCode: ${formatCode}")
                    processTag(handler, tagId, Int32(tagValueOffset), Int32(componentCount), formatCode, reader)
                }
            }
            let finalTagOffset:Int32 = calculateTagOffset(ifdOffset, dirTagCount)
            var nextIfdOffset:Int32 = reader.getInt32(finalTagOffset)
            if (nextIfdOffset != 0) {
                nextIfdOffset = nextIfdOffset + tiffHeaderOffset
                if (Int64(nextIfdOffset) >= reader.getLength()) {
                    return
                } else {
                    if (nextIfdOffset < ifdOffset) {
                        return
                    }
                }
                if (handler.hasFollowerIfd()) {
                    processIfd(handler, reader, processedIfdOffsets, nextIfdOffset, tiffHeaderOffset)
                }
            }
        } finally {
            handler.endingIFD()
            if (let Some(v) <- resetByteOrder) {
                reader.setMotorolaByteOrder(v)
            }
        }
    }
    private static func processTag(handler: TiffHandler, tagId: Int32, tagValueOffset: Int32, componentCount: Int32, formatCode: Int32, reader: RandomAccessReader): Unit {
        match (formatCode) {
            case 1 =>
                if (componentCount == 1) {
                    handler.setInt8u(tagId, reader.getUInt8(tagValueOffset))
                } else {
                    var array:ArrayList<Int16> = ArrayList<Int16>()
                    for (i in 0..componentCount) {
                        array.add(reader.getUInt8(tagValueOffset + i))
                    }
                    handler.setInt8uArray(tagId, array.toArray())
                }
            case 2 => handler.setString(tagId, reader.getNullTerminatedStringValue(tagValueOffset, componentCount, Charsets.UTF8))
            case 3 =>
                if (componentCount == 1) {
                    handler.setInt16u(tagId, reader.getUInt16(tagValueOffset))
                } else {
                    var array:ArrayList<Int32> = ArrayList<Int32>()
                    for (i in 0..componentCount) {
                        array.add(reader.getUInt16(tagValueOffset + (i * 2)))
                    }
                    handler.setInt16uArray(tagId, array.toArray())
                }
            case 4 =>
                if (componentCount == 1) {
                    handler.setInt32u(tagId, reader.getUInt32(tagValueOffset))
                } else {
                    var array:ArrayList<Int64> = ArrayList<Int64>()
                    for (i in 0..componentCount) {
                        array.add(reader.getUInt32(tagValueOffset + (i * 4)))
                    }
                    handler.setInt32uArray(tagId, array.toArray())
                }
            case 5 =>
                if (componentCount == 1) {
                    handler.setRational(tagId, Rational(reader.getUInt32(tagValueOffset), reader.getUInt32(tagValueOffset + 4)))
                } else {
                    if (componentCount > 1) {
                        var array:ArrayList<Rational> = ArrayList<Rational>()
                        for (i in 0..componentCount) {
                            array.add(Rational(reader.getUInt32(tagValueOffset + (8 * i)), reader.getUInt32(tagValueOffset + 4 + (8 * i))))
                        }
                        handler.setRationalArray(tagId, array.toArray())
                    }
                }
            case 6 =>
                if (componentCount == 1) {
                    handler.setInt8s(tagId, reader.getInt8(tagValueOffset))
                } else {
                    var array:ArrayList<UInt8> = ArrayList<UInt8>()
                    for (i in 0..componentCount) {
                        array.add(reader.getInt8(tagValueOffset + i))
                    }
                    handler.setInt8sArray(tagId, array.toArray())
                }
            
            case 7 => handler.setByteArray(tagId, reader.getBytes(tagValueOffset, componentCount))
            case 8 =>
                if (componentCount == 1) {
                    handler.setInt16s(tagId, Int32(reader.getInt16(tagValueOffset)))
                } else {
                    var array:ArrayList<Int16> = ArrayList<Int16>()
                    for (i in 0..componentCount) {
                        array.add(reader.getInt16(tagValueOffset + (i * 2)))
                    }
                    handler.setInt16sArray(tagId, array.toArray())
                }
            case 9 =>
                if (componentCount == 1) {
                    handler.setInt32s(tagId, reader.getInt32(tagValueOffset))
                } else {
                    var array:ArrayList<Int32> = ArrayList<Int32>()
                    for (i in 0..componentCount) {
                        array.add(reader.getInt32(tagValueOffset + (i * 4)))
                    }
                    handler.setInt32sArray(tagId, array.toArray())
                }            
            case 10 =>
                if (componentCount == 1) {
                    handler.setRational(tagId, Rational(Int64(reader.getInt32(tagValueOffset)), Int64(reader.getInt32(tagValueOffset + 4))))
                } else {
                    if (componentCount > 1) {
                        var array:ArrayList<Rational> = ArrayList<Rational>()
                        for (i in 0..componentCount) {
                            array.add(Rational(Int64(reader.getInt32(tagValueOffset + (8 * i))), Int64(reader.getInt32(tagValueOffset + 4 + (8 * i)))))
                        }
                        handler.setRationalArray(tagId, array.toArray())
                    }
                }

            case 11 =>
                if (componentCount == 1) {
                    println("tagId = ${tagId}, reader.getFloat32(tagValueOffset) = ${reader.getFloat32(tagValueOffset)}")
                    handler.setFloat(tagId, reader.getFloat32(tagValueOffset))
                } else {
                    var array:ArrayList<Float32> = ArrayList<Float32>()
                    for (i in 0..componentCount) {
                        array.add(reader.getFloat32(tagValueOffset + (i * 4)))
                    }
                    handler.setFloatArray(tagId, array.toArray())
                }
            case 12 =>
                if (componentCount == 1) {
                    println("tagId = ${tagId}, reader.getDouble64(tagValueOffset) = ${reader.getDouble64(tagValueOffset)}")
                    handler.setDouble(tagId, reader.getDouble64(tagValueOffset))
                } else {
                    var array:ArrayList<Float64> = ArrayList<Float64>()
                    for (i in 0..componentCount) {
                        array.add(reader.getDouble64(tagValueOffset + (i * 8)))
                    }
                    handler.setDoubleArray(tagId, array.toArray())
                }
            case _ => handler.error("Invalid TIFF tag format code ${formatCode} for tag ${tagId}")
        }
    }

    /**
     * Determine the offset of a given tag within the specified IFD.
     *
     * @param ifdStartOffset the offset at which the IFD starts
     * @param entryNumber    the zero-based entry number
     */
    private static func calculateTagOffset(ifdStartOffset: Int32, entryNumber: Int32): Int32 {
        return ifdStartOffset + 2 + (12 * entryNumber)
    }
}
