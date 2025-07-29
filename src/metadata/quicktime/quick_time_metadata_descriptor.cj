/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * @author Payton Garland
 */
public class QuickTimeMetadataDescriptor <: QuickTimeDescriptor {
    public init(directory: QuickTimeDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0502 => return getArtworkDescription()
            case 0x0517 => return getLocationRoleDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getArtworkDescription(): ?String {
        return getByteLengthDescription(QuickTimeMetadataDirectory.TAG_ARTWORK)
    }

    public func getLocationRoleDescription(): ?String {
        return getIndexedDescription(QuickTimeMetadataDirectory.TAG_LOCATION_ROLE, 0, ["Shooting location", "Real location", "Fictional location"])
    }
}
