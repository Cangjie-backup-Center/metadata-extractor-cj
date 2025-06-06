/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyType6MakernoteDescriptor <: TagDescriptor<SonyType6MakernoteDirectory> {

    public init(directory: SonyType6MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x2000 => return getMakernoteThumbVersionDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getMakernoteThumbVersionDescription(): ?String {
        return getVersionBytesDescription(SonyType6MakernoteDirectory.TAG_MAKERNOTE_THUMB_VERSION, 2)
    }
}
