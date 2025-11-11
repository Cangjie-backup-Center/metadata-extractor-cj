/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.lang.*
import metadata_extractor4cj.metadata.* 

public class JpegDnlReader <: JpegSegmentMetadataReader {

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.DNL]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        for (segmentBytes in segments) {
            extract(segmentBytes, metadata, segmentType)
        }
    }

    public func extract(segmentBytes: Array<UInt8>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.DNL.toString()) {
            return; // 非目标类型，直接返回，不处理
        } 
        let dir = metadata.getFirstDirectoryOfType("JpegDirectory")
        if(dir.isNone()){
            let errorDirectory = ErrorDirectory()
            metadata.addDirectory(errorDirectory)
            errorDirectory.addError("DNL segment found without SOFx - illegal JPEG format")
            return
        }
        let reader: SequentialReader = SequentialByteArrayReader(segmentBytes)
        var directory = dir.getOrThrow()

        try {
            let i = directory.getInteger(JpegDirectory.TAG_IMAGE_HEIGHT)
            if (i == 0) {
                directory.setInt(JpegDirectory.TAG_IMAGE_HEIGHT, reader.getUInt16())
            }
        } catch (ex: Exception) {
            directory.addError(ex.message)
        }
    }
}
