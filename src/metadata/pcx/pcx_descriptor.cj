/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.pcx


public class PcxDescriptor <: TagDescriptor<PcxDirectory> {

    public init(directory: PcxDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1 => return getVersionDescription()
            case 10 => return getColorPlanesDescription()
            case 12 => return getPaletteTypeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getVersionDescription(): ?String {
        return getIndexedDescription(PcxDirectory.TAG_VERSION, ["2.5 with fixed EGA palette information", "null", "2.8 with modifiable EGA palette information", "2.8 without palette information (default palette)", "PC Paintbrush for Windows", "3.0 or better"])
    }

    public func getColorPlanesDescription(): ?String {
        return getIndexedDescription(PcxDirectory.TAG_COLOR_PLANES, 3, ["24-bit color", "16 colors"])
    }

    public func getPaletteTypeDescription(): ?String {
        return getIndexedDescription(PcxDirectory.TAG_PALETTE_TYPE, 1, ["Color or B&W", "Grayscale"])
    }
}
