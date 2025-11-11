/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class ExifReader <: JpegSegmentMetadataReader {

    public static let JPEG_SEGMENT_PREAMBLE:String = "Exif\0\0"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APP1]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (!refEq(segmentType, JpegSegmentType.APP1)) {
            throw Exception("Not an Exif segment")
        }
        for (segmentBytes in segments) {
            if (startsWithJpegExifPreamble(segmentBytes)) {
                extract(ByteArrayReader(segmentBytes), metadata, Int32(JPEG_SEGMENT_PREAMBLE.size))
            }
        }
    }

    public static func startsWithJpegExifPreamble(bytes: Array<UInt8>): Bool {
        return bytes.size >= JPEG_SEGMENT_PREAMBLE.size && 
            String.fromUtf8(bytes[0..JPEG_SEGMENT_PREAMBLE.size]) == JPEG_SEGMENT_PREAMBLE
    }

    /**
     * Reads TIFF formatted Exif data from start of the specified {@link RandomAccessReader}.
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit {
        extract(reader, metadata, 0)
    }

    /**
     * Reads TIFF formatted Exif data a specified {@link RandomAccessReader}.
     */
    public func extract(reader: RandomAccessReader, metadata: Metadata, readerOffset: Int32): Unit {
        extract(reader, metadata, readerOffset,None)
    }

    public func extract(reader: RandomAccessReader, metadata: Metadata, readerOffset: Int32, parentDirectory: ?Directory): Unit {
        let exifTiffHandler = ExifTiffHandler(metadata, parentDirectory, readerOffset)
        try {
            TiffReader().processTiff(reader, exifTiffHandler, readerOffset)
        } catch (e: TiffProcessingException) {
            exifTiffHandler.error("Exception processing TIFF data: " + e.message)
        } catch (e: IOException) {
            exifTiffHandler.error("Exception processing TIFF data: " + e.message)
        }    
    }
}
