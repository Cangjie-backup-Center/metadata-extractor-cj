/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*

public interface JpegSegmentMetadataReader {
    func getSegmentTypes(): Iterable<JpegSegmentType>

    func readJpegSegments(segments: Iterable<Array<UInt8>>,metadata: Metadata,segmentType: JpegSegmentType): Unit
}
