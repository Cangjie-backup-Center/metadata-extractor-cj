/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class PhotoshopReader <: JpegSegmentMetadataReader {

    static let JPEG_SEGMENT_PREAMBLE = "Photoshop 3.0"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APPD]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        let preambleLength = JPEG_SEGMENT_PREAMBLE.size
        for (segmentBytes in segments) {
            if (segmentBytes.size < preambleLength + 1 || JPEG_SEGMENT_PREAMBLE !=  String.fromUtf8(segmentBytes[0..preambleLength])) {
                continue
            }
            extract(SequentialByteArrayReader(segmentBytes, Int32(preambleLength + 1)), Int64(segmentBytes.size) - preambleLength - 1, metadata)
        }
    }

    public func extract(reader: SequentialReader, length: Int64, metadata: Metadata): Unit {
        extract(reader, length, metadata, None)
    }

    public func extract(reader: SequentialReader, length: Int64, metadata: Metadata, parentDirectory: ?Directory): Unit {
        let directory = PhotoshopDirectory()
        metadata.addDirectory(directory)
        if (let Some(v) <- parentDirectory) {
            directory.setParent(v)
        }
        var pos = 0
        var clippingPathCount = 0
        while (pos < length) {
            try {
                let signature = reader.getString(4)
                pos += 4
                let tagType = reader.getUInt16()
                pos += 2
                var descriptionLength = Int64(reader.getUInt8())
                pos += 1
                if (descriptionLength < 0 || descriptionLength + pos > length) {
                    throw ImageProcessingException("Invalid string length")
                }
                let description = StringBuilder()
                descriptionLength += pos
                while (pos < descriptionLength) {
                    description.append(Rune(reader.getUInt8()))
                    pos++
                }
                if (pos % 2 != 0) {
                    reader.skip(1)
                    pos++
                }
                let byteCount = reader.getInt32()
                pos += 4
                var tagBytes = reader.getBytes(byteCount) 
                pos += Int64(byteCount)
                if (pos % 2 != 0) {
                    reader.skip(1)
                    pos++
                }
                if (signature == "8BIM") {
                    if (tagType == PhotoshopDirectory.TAG_IPTC) {
                        IptcReader().extract(SequentialByteArrayReader(tagBytes), metadata, tagBytes.size, directory)
                    } else {
                        if (tagType == PhotoshopDirectory.TAG_ICC_PROFILE_BYTES) {
                            IccReader().extract(ByteArrayReader(tagBytes), metadata, directory)
                        } else {
                            if (tagType == PhotoshopDirectory.TAG_EXIF_DATA_1 || tagType == PhotoshopDirectory.TAG_EXIF_DATA_3) {
                                ExifReader().extract(ByteArrayReader(tagBytes), metadata, 0, directory)
                            } else {
                                if (tagType == 0x0424) { 

                                }else if (tagType >= 0x07D0 && tagType <= 0x0BB6) {
                                    clippingPathCount++
                                    tagBytes.concat(Array<UInt8>(tagBytes.size+description.size+1,repeat:0))
                                    for (i in tagBytes.size - description.size..tagBytes.size) {
                                        if (i % (tagBytes.size - description.size - 1 + description.size) == 0) {
                                            tagBytes[i] = UInt8(description.size)
                                        } else {
                                            tagBytes[i] = description.toString()[i - (tagBytes.size - description.size - 1)]
                                        }
                                    }
                                    PhotoshopDirectory._tagNameMap.add(Int32(0x07CF + clippingPathCount), "Path Info ${clippingPathCount}")
                                    directory.setByteArray(Int32(0x07CF + clippingPathCount), tagBytes)
                                } else {
                                    directory.setByteArray(tagType, tagBytes)
                                }
                                if (tagType >= 0x0fa0 && tagType <= 0x1387) {
                                    PhotoshopDirectory._tagNameMap.add(tagType, "Plug-in ${tagType - 0x0fa0 + 1} Data")
                                }
                            }
                        }
                    }
                } else {
                    directory.setByteArray(tagType, tagBytes)
                }
            } catch (ex: Exception) {
                directory.addError(ex.message)
                return
            }
        }
    }
}
