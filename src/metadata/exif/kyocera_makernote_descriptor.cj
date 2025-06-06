/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class KyoceraMakernoteDescriptor <: TagDescriptor<KyoceraMakernoteDirectory> {

    public init(directory: KyoceraMakernoteDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getProprietaryThumbnailDataDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getProprietaryThumbnailDataDescription(): ?String {
        return getByteLengthDescription(KyoceraMakernoteDirectory.TAG_PROPRIETARY_THUMBNAIL)
    }
}
