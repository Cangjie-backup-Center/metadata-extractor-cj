/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3


public class Mp3Descriptor <: TagDescriptor<Mp3Directory>{

    public init(directory: Mp3Directory){
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        return super.getDescription(tagType)
    }

}