/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class PsdHeaderDescriptor <: TagDescriptor<PsdHeaderDirectory> {

    private static let _class_Name = "PsdHeaderDescriptor"

    public func getClassName():String {
        return _class_Name
    }

    public init(directory: PsdHeaderDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 107 => return getChannelCountDescription()
            case 108 => return getBitsPerChannelDescription()
            case 109 => return getColorModeDescription()
            case 110 => return getImageHeightDescription()
            case 111 => return getImageWidthDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getChannelCountDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(PsdHeaderDirectory.TAG_CHANNEL_COUNT)){
            if(value == 1){
                return "${value} channel"
            }else{
                return "${value} channels"
            }
        }
        return None
    }

    public func getBitsPerChannelDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(PsdHeaderDirectory.TAG_BITS_PER_CHANNEL)){
            if(value == 1){
                return "${value} bit per channel"
            }else{
                return "${value} bits per channel"
            }
        }
        return None
    }

    public func getColorModeDescription(): ?String {
        return getIndexedDescription(PsdHeaderDirectory.TAG_COLOR_MODE, ["Bitmap", "Grayscale", "Indexed", "RGB", "CMYK","None","Multichannel", "Duotone", "Lab"])
    }

    public func getImageHeightDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(PsdHeaderDirectory.TAG_IMAGE_HEIGHT)){
            if(value == 1){
                return "${value} pixel"
            }else{
                return "${value} pixels"
            }
        }
        return None
    }

    public func getImageWidthDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(PsdHeaderDirectory.TAG_IMAGE_WIDTH)){
            if(value == 1){
                return "${value} pixel"
            }else{
                return "${value} pixels"
            }
        }
        return None
    }
}
