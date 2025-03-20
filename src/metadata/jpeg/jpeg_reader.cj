/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.lang.*
import metadata_extractor4cj.metadata.*


/**
 * Decodes JPEG SOFn data, populating a {@link Metadata} object with tag values in a {@link JpegDirectory}.
 *
 */
public class JpegReader <: JpegSegmentMetadataReader {

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.SOF0, 
        JpegSegmentType.SOF1, 
        JpegSegmentType.SOF2, 
        JpegSegmentType.SOF3, 
        JpegSegmentType.SOF5, 
        JpegSegmentType.SOF6, 
        JpegSegmentType.SOF7, 
        JpegSegmentType.SOF9, 
        JpegSegmentType.SOF10, 
        JpegSegmentType.SOF11, 
        JpegSegmentType.SOF13, 
        JpegSegmentType.SOF14, 
        JpegSegmentType.SOF15]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        for (segmentBytes in segments) {
            extract(segmentBytes, metadata, segmentType)
        }
    }

    @OverflowWrapping
    public func extract(segmentBytes: Array<UInt8>, metadata: Metadata, segmentType: JpegSegmentType): Unit {

        let directory = JpegDirectory()
        metadata.addDirectory(directory)
        directory.setInt(JpegDirectory.TAG_COMPRESSION_TYPE, Int32(Int8(segmentType.byteValue) - Int8(JpegSegmentType.SOF0.byteValue)))
        let reader: SequentialByteArrayReader = SequentialByteArrayReader(segmentBytes)
        var data = reader._bytes

        try {
            directory.setInt(JpegDirectory.TAG_DATA_PRECISION, Int32(reader.getUInt8()))

            directory.setInt(JpegDirectory.TAG_IMAGE_HEIGHT, reader.getUInt16())
            directory.setInt(JpegDirectory.TAG_IMAGE_WIDTH, reader.getUInt16())
            let componentCount = reader.getUInt8()
            directory.setInt(JpegDirectory.TAG_NUMBER_OF_COMPONENTS, Int32(componentCount))
            for (i in 0..Int64(componentCount)) {
                let componentId = reader.getUInt8()
                let samplingFactorByte = reader.getUInt8()
                let quantizationTableNumber = reader.getUInt8()
                let component = JpegComponent(Int32(componentId), Int32(samplingFactorByte), Int32(quantizationTableNumber))
                directory.setObject(Int32(Int64(JpegDirectory.TAG_COMPONENT_DATA_1) + i), component)
            }
        } catch (ex: Exception) {
            directory.addError(ex.message)
        }
    }
}
