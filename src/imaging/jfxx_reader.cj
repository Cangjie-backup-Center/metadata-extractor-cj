/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
/**
 * Reader for JFXX (JFIF extensions) data, found in the APP0 JPEG segment.
 *
 * <ul>
 *   <li>http://en.wikipedia.org/wiki/JPEG_File_Interchange_Format</li>
 *   <li>http://www.w3.org/Graphics/JPEG/jfif3.pdf</li>
 * </ul>
 *
 * @author Drew Noakes
 */
public class JfxxReader <: JpegSegmentMetadataReader & MetadataReader {

    public static let PREAMBLE = "JFXX"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APP0]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        for (segmentBytes in segments) {
            if (segmentBytes.size >= PREAMBLE.size && PREAMBLE == String.fromUtf8(segmentBytes[0..PREAMBLE.size])) {
                extract(ByteArrayReader(segmentBytes), metadata)
            }
        }
    }

    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit {
        let directory = JfxxDirectory()
        metadata.addDirectory(directory)
        try {
            directory.setInt(JfxxDirectory.TAG_EXTENSION_CODE, Int32(reader.getUInt8(JfxxDirectory.TAG_EXTENSION_CODE)))
        } catch (me: IOException) {
            directory.addError(me.message)
        }
    }
}
