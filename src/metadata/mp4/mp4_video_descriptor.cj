/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*


public class Mp4VideoDescriptor <: TagDescriptor<Mp4VideoDirectory> {
    public init(directory: Mp4VideoDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 204 | 205 => return getPixelDescription(tagType)
            case 209 => return getDepthDescription()
            case 213 => return getColorTableDescription()
            case 211 => return getGraphicsModeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getPixelDescription(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getString(tagType)){
            return  (value) + " pixels" 
        }
        return None
    }

    private func getDepthDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(Mp4VideoDirectory.TAG_DEPTH)){
            match (value) {
                case 1 | 2 | 4 | 8 | 16 | 24 | 32 => return  "${value}-bit color"
                case 40 | 36 | 34 => return "${value-32}-bit grayscale"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    private func getColorTableDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(Mp4VideoDirectory.TAG_COLOR_TABLE)){
            match (value) {
                case -1 =>
                    if(let Some(depth) <-  _directory.getInteger(Mp4VideoDirectory.TAG_DEPTH)){
                        if (depth < 16) {
                            return "Default"
                        } else {
                            return "None"
                        }
                    }
                  
                case 0 => return "Color table within file"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    private func getGraphicsModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(Mp4VideoDirectory.TAG_GRAPHICS_MODE)){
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
