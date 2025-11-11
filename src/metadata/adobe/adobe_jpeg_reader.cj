/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.adobe


public class AdobeJpegReader <: JpegSegmentMetadataReader {

    public static let PREAMBLE:String = "Adobe"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        let src: Array<JpegSegmentType> = [JpegSegmentType.APPE]
        return src.iterator()
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.APPE.toString()) {
            return; // 非目标类型，直接返回，不处理
        }
        for (bytes in segments) {
            if (bytes.size == 12 && PREAMBLE.equalsIgnoreAsciiCase(String.fromUtf8(bytes[0..PREAMBLE.size]))) {
                extract(SequentialByteArrayReader(bytes), metadata)
            }
        }
    }

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        let directory = AdobeJpegDirectory()
        metadata.addDirectory(directory)
        try {
            reader.setMotorolaByteOrder(false)
            if (!(reader.getString(Int32(PREAMBLE.size)) == PREAMBLE)) {
                directory.addError("Invalid Adobe JPEG data header.")
                return
            }
            directory.setInt(AdobeJpegDirectory.TAG_DCT_ENCODE_VERSION, reader.getUInt16())
            directory.setInt(AdobeJpegDirectory.TAG_APP14_FLAGS0, reader.getUInt16())
            directory.setInt(AdobeJpegDirectory.TAG_APP14_FLAGS1, reader.getUInt16())
            directory.setInt(AdobeJpegDirectory.TAG_COLOR_TRANSFORM, Int32(reader.getInt8()))
        } catch (ex: Exception) {
            directory.addError("IO exception processing data: " + ex.message)
        }
    }
}
