/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.eps

public class EpsDescriptor <: TagDescriptor<EpsDirectory> {
    public init(directory: EpsDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 28 | 29 => return getPixelDescription(tagType)
            case 32 | 33 => return getByteSizeDescription(tagType)
            case 30 => return getColorTypeDescription()
            case _ => return _directory.getString(tagType)
        }
    }

    public func getPixelDescription(tagType: Int32): ?String {
        if(let Some(v) <- _directory.getString(tagType)){
            return "${v} pixels"
        }
        return None
    }

    public func getByteSizeDescription(tagType: Int32): ?String {
        if(let Some(v) <- _directory.getString(tagType)){
            return "${v} bytes"
        }
        return None
    }

    public func getColorTypeDescription(): ?String {
        return getIndexedDescription(EpsDirectory.TAG_COLOR_TYPE, 1, ["Grayscale", "Lab", "RGB", "CMYK"])
    }
}
