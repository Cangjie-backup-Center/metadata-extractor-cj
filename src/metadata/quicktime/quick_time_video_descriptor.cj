/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * 
 */
public class QuickTimeVideoDescriptor <: QuickTimeDescriptor {
    public init(directory: QuickTimeVideoDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 4 | 5 => return getPixelDescription(tagType)
            case 9 => return getDepthDescription(tagType)
            case 13 => return getColorTableDescription(tagType)
            case 11 => return getGraphicsModeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getPixelDescription(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getString(tagType)){
            return "${value} pixels"
        }
        return None
    }

    private func getDepthDescription(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getInteger(tagType)){
            match (value) {
            case 1 | 2 | 4 | 8 | 16 | 24 | 32 => return "${value}-bit color"
            case 40 | 36 | 34 => return "${value-32}-bit grayscale"
            case _ => return "Unknown (${value})"
            }
        }
            return None  
    }

    private func getColorTableDescription(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getInteger(tagType)){
            match (value) {
                case -1 =>
                    let depth = _directory.getInteger(QuickTimeVideoDirectory.TAG_DEPTH)
                    if (let Some(v) <- depth && v < 16) {
                        return "Default"
                    } else {
                        return "None"
                    }
                case 0 => return "Color table within file"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    private func getGraphicsModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(QuickTimeVideoDirectory.TAG_GRAPHICS_MODE)){
            match (value) {
                case 0x00 => return "Copy"
                case 0x40 => return "Dither copy"
                case 0x20 => return "Blend"
                case 0x24 => return "Transparent"
                case 0x100 => return "Straight alpha"
                case 0x101 => return "Premul white alpha"
                case 0x102 => return "Premul black alpha"
                case 0x104 => return "Straight alpha blend"
                case 0x103 => return "Composition (dither copy)"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }
}
