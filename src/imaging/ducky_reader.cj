/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class DuckyReader <: JpegSegmentMetadataReader {

    private static let JPEG_SEGMENT_PREAMBLE = "Ducky"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APPC]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.APPC.toString()) {
            return; // 非目标类型，直接返回，不处理
        } 
        let preambleLength = JPEG_SEGMENT_PREAMBLE.size
        for (segmentBytes in segments) {
            if (segmentBytes.size < preambleLength || JPEG_SEGMENT_PREAMBLE != String.fromUtf8(segmentBytes[0..preambleLength])) {
                continue
            }
            extract(SequentialByteArrayReader(segmentBytes, Int32(preambleLength)), metadata)
        }
    }

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        let directory = DuckyDirectory()
        metadata.addDirectory(directory)
        try {
            while (true) {
                let tag = reader.getUInt16()
                if (tag == 0) {
                    break
                }
                let length = reader.getUInt16()
                match (tag) {
                    case 1 =>
                        if (length != 4) {
                            directory.addError("Unexpected length for the quality tag")
                            return
                        }
                        directory.setInt(tag, reader.getInt32())
                    case 2 | 3 =>
                        reader.skip(4)
                        directory.setStringValue(tag, reader.getStringValue(Int32(length - 4), Charsets.UTF16BE))
                    case _ => directory.setByteArray(tag, reader.getBytes(length))
                }
            }
        } catch (e: IOException) {
            directory.addError(e.message)
        }
    }
}
