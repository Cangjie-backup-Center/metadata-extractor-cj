/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.iptc
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.metadata.jpeg.*
import metadata_extractor4cj.lang.*
import std.convert.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import std.collection.*


/**
 * Decodes IPTC binary data, populating a {@link Metadata} object with tag values in an {@link IptcDirectory}.
 *
 */
public class IptcReader <: JpegSegmentMetadataReader {

    private static let IptcMarkerByte:UInt8 = 0x1c

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APPD]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.APPD.toString()) {
            return; // 非目标类型，直接返回，不处理
        } 
        for (segmentBytes in segments) {
            if (Int64(segmentBytes.size) != 0 && segmentBytes[0].compare(UInt8(IptcMarkerByte)) == Ordering.EQ) {
                extract(SequentialByteArrayReader(segmentBytes), metadata, Int64(segmentBytes.size))
            }
        }
    }

    /**
     * Performs the IPTC data extraction, adding found values to the specified instance of {@link Metadata}.
     */
    public func extract(reader: SequentialReader, metadata: Metadata, length: Int64): Unit {
        extract(reader, metadata, length, None)
    }

    /**
     * Performs the IPTC data extraction, adding found values to the specified instance of {@link Metadata}.
     */
    public func extract(reader: SequentialReader, metadata: Metadata, length: Int64, parentDirectory: ?Directory): Unit {
        let directory = IptcDirectory()
        metadata.addDirectory(directory)
        if (let Some(v) <- parentDirectory) {
            directory.setParent(v)
        }
        var offset: Int32 = 0
        while (Int64(offset) < length) {
            var startByte:Int16 = 0
            try {
                startByte = reader.getUInt8()
                offset++
            } catch (e:Exception) {
                directory.addError("Unable to read starting byte of IPTC tag");
                return;
            }
            
            if (Int64(startByte) != Int64(IptcMarkerByte)) {
                if (Int64(offset) != length) {
                    directory.addError("Invalid IPTC tag marker at offset ${((offset - 1).toString())}. Expected \'0x" + (Int32(IptcMarkerByte)).format("x") + "\' but got \'0x" + (Int32(startByte)).format("x") + "\'.")
                }
                return
            }

            if (Int64(offset) + 4 > length) {
                directory.addError("Too few bytes remain for a valid IPTC tag")
                return
            }

            var directoryType: Int32 = 0
            var tagType: Int32 = 0
            var tagByteCount: Int32 = 0
            try {
                directoryType = Int32(reader.getUInt8())
                tagType = Int32(reader.getUInt8())
                tagByteCount = reader.getUInt16()
                if (tagByteCount > 0x7FFF) {
                    tagByteCount = ((tagByteCount & 0x7FFF) << 16) | reader.getUInt16()
                    offset += 2
                }
                offset += 4
            } catch (e: Exception) {
                directory.addError("IPTC data segment ended mid-way through tag descriptor")
                return
            }

            if (Int64(offset) + Int64(tagByteCount) > length) {
                directory.addError("Data for tag extends beyond end of IPTC segment")
                return
            }

            try {
                processTag(reader, directory, directoryType, tagType, tagByteCount)
            } catch (e: Exception) {
                directory.addError("Error processing IPTC tag")
                return
            }
            
            offset += tagByteCount
        }
    }

    private func processTag(reader: SequentialReader, directory: Directory, directoryType: Int32, tagType: Int32, tagByteCount: Int32): Unit {
        let tagIdentifier = tagType | (directoryType << 8)
        if (tagByteCount == 0) {
            directory.setString(tagIdentifier, "")
            return
        }
        match (tagIdentifier) {
            case 0x015A => 
                let bytes = reader.getBytes(tagByteCount) // [Int64 UInt8](tagByteCount)
                var charsetName = Iso2022Converter.convertISO2022CharsetToCharset(bytes)
                if (let Some(v) <- charsetName) {
                    directory.setString(tagIdentifier, v)
                }
                charsetName = String.fromUtf8(bytes)
                return
            case 0x0100 | 0x0200 | 0x0116 | 0x017a | 0x0246 => 
                if (tagByteCount >= 2) {
                    let shortValue = Int32(reader.getUInt16())
                    reader.skip(Int64(tagByteCount) - 2)
                    directory.setInt(tagIdentifier, shortValue)
                    return
                }
            case 0X020A =>
                directory.setInt(tagIdentifier, Int32(reader.getUInt8()))
                reader.skip(Int64(tagByteCount) - 1)
                return
            case _ => 
                var charset: Charset = Charsets.UTF8
                if(let Some(v) <- directory.getString(IptcDirectory.TAG_CODED_CHARACTER_SET)){
                    charset = Charsets.forName(v).getOrThrow()
                }
                let string: StringValue = reader.getStringValue(tagByteCount, charset)
                if (directory.containsTag(tagIdentifier)) {
                    let oldStrings = directory.getStringValueArray(tagIdentifier)
                    var newStrings: Array<StringValue>
                    if (let Some(w) <- oldStrings) {
                        newStrings = w.concat(w)
                    } else {
                        newStrings = [StringValue([],Charsets.UTF8)]
                    }
                    newStrings[newStrings.size - 1] = string
                    directory.setStringValueArray(tagIdentifier, newStrings)
                } else {
                    directory.setStringValue(tagIdentifier, string)
                } 
        }
        
    }
}
