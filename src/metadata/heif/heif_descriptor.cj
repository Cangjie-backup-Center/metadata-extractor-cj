/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public class HeifDescriptor <: TagDescriptor<HeifDirectory> {
    public init(directory: HeifDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 4 | 5 => return getPixelDescription(tagType)
            case 6 => return getRotationDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getPixelDescription(tagType: Int32): ?String {
        if(let Some(v) <- _directory.getString(tagType)){
            return "${v} pixels"
        }
        return None
    }

    public func getRotationDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(HeifDirectory.TAG_IMAGE_ROTATION)){
            return "${value*90} degrees"
        }
        return None
    }
}
