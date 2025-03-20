/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import metadata_extractor4cj.lang.RandomAccessReader

public interface MetadataReader {
    func extract(reader: RandomAccessReader, metadata: Metadata): Unit
}
