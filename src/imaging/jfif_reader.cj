/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
/**
 * Reader for JFIF data, found in the APP0 JPEG segment.
 *
 * <ul>
 *   <li>http://en.wikipedia.org/wiki/JPEG_File_Interchange_Format</li>
 *   <li>http://www.w3.org/Graphics/JPEG/jfif3.pdf</li>
 * </ul>
 *
 */
public class JfifReader <: JpegSegmentMetadataReader & MetadataReader {

    public static let PREAMBLE = "JFIF"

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
        let directory = JfifDirectory()
        metadata.addDirectory(directory)
        try {
            directory.setInt(JfifDirectory.TAG_VERSION, reader.getUInt16(JfifDirectory.TAG_VERSION))
            directory.setInt(JfifDirectory.TAG_UNITS, Int32(reader.getUInt8(JfifDirectory.TAG_UNITS)))
            directory.setInt(JfifDirectory.TAG_RESX, reader.getUInt16(JfifDirectory.TAG_RESX))
            directory.setInt(JfifDirectory.TAG_RESY, reader.getUInt16(JfifDirectory.TAG_RESY))
            directory.setInt(JfifDirectory.TAG_THUMB_WIDTH, Int32(reader.getUInt8(JfifDirectory.TAG_THUMB_WIDTH)))
            directory.setInt(JfifDirectory.TAG_THUMB_HEIGHT, Int32(reader.getUInt8(JfifDirectory.TAG_THUMB_HEIGHT)))
        } catch (me: Exception) {
            directory.addError(me.message)
        }
    }
}
