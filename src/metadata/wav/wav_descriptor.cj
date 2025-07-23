/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.wav

public class WavDescriptor <: TagDescriptor<WavDirectory> {
    public init(directory: WavDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        return super.getDescription(tagType)
    }
}
