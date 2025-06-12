/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.ico


public class IcoDescriptor <: TagDescriptor<IcoDirectory> {

    public init(directory: IcoDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1 => return getImageTypeDescription()
            case 2 => return getImageWidthDescription()
            case 3 => return getImageHeightDescription()
            case 4 => return getColourPaletteSizeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getImageTypeDescription(): ?String {
        return getIndexedDescription(IcoDirectory.TAG_IMAGE_TYPE, 1, ["Icon", "Cursor"])
    }

    public func getImageWidthDescription(): ?String {
        let width = _directory.getInteger(IcoDirectory.TAG_IMAGE_WIDTH) ?? return None
        let src = if (width == 0) {
            "256"
        }else{
            "${width}"
        }
        return src + " pixels"
    }

    public func getImageHeightDescription(): ?String {
        let width = _directory.getInteger(IcoDirectory.TAG_IMAGE_HEIGHT) ?? return None
        let src = if (width == 0) {
            "256"
        }else{
            "${width}"
        }
        return src + " pixels"
    }

    public func getColourPaletteSizeDescription(): ?String {
        let size = _directory.getInteger(IcoDirectory.TAG_COLOUR_PALETTE_SIZE) ?? return None
        if (size == 0) {
            return "No palette"
        }else {
            let src = if (size == 0) {
                ""
            } else {
                "s"
            }
            return "${size}" + " colour" + src
        }
        
    }
}
