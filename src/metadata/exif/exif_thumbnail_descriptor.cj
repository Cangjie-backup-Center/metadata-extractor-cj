/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifThumbnailDescriptor <: ExifDescriptorBase<ExifThumbnailDirectory> {
    private static let _class_Name = "ExifThumbnailDescriptor"

    public func getClassName():String {
        return _class_Name
    }

    public init(directory: ExifThumbnailDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0201 => return getThumbnailOffsetDescription()
            case 0x0202 => return getThumbnailLengthDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getThumbnailLengthDescription(): ?String {
        if(let Some(value) <- _directory.getString(0x0202)){
            return "${value} bytes"
        }
        return None
    }

    public func getThumbnailOffsetDescription(): ?String {
        if(let Some(value) <- (_directory as ExifThumbnailDirectory).getOrThrow().getAdjustedThumbnailOffset()){
            return "${value} bytes"
        }
        return None
    }
}
