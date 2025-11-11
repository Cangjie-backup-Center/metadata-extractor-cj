/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.StringValue
import charset4cj.charset.*


/**
 * Decodes the comment stored within JPEG files, populating a {@link Metadata} object with tag values in a
 * {@link JpegCommentDirectory}.
 *
 * 
 */
public class JpegCommentReader <: JpegSegmentMetadataReader{

    public override func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.COM]
    }

    public override func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.COM.toString()) {
            return; // 非目标类型，直接返回，不处理
        }        
        for (segmentBytes in segments) {
            let directory = JpegCommentDirectory()
            metadata.addDirectory(directory)
            var tag_comment = StringValue(segmentBytes, Charsets.UTF8)
            directory.setStringValue(JpegCommentDirectory.TAG_COMMENT, tag_comment)
        }
    }
}
