/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonType1MakernoteDescriptor <: TagDescriptor<NikonType1MakernoteDirectory> {

    public init(directory: NikonType1MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0003 => return getQualityDescription()
            case 0x0004 => return getColorModeDescription()
            case 0x0005 => return getImageAdjustmentDescription()
            case 0x0006 => return getCcdSensitivityDescription()
            case 0x0007 => return getWhiteBalanceDescription()
            case 0x0008 => return getFocusDescription()
            case 0x000A => return getDigitalZoomDescription()
            case 0x000B => return getConverterDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getConverterDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_CONVERTER, ["None", "Fisheye converter"])
    }

    public func getDigitalZoomDescription(): ?String {
        let values = _directory.getRational(NikonType1MakernoteDirectory.TAG_DIGITAL_ZOOM)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value.getNumerator() == 0) { 
            return "No digital zoom" 
        } else { 
            return value.toSimpleString(true) + "x digital zoom" 
        } 
    }

    public func getFocusDescription(): ?String {
        let values = _directory.getRational(NikonType1MakernoteDirectory.TAG_FOCUS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value.getNumerator() == 1 && value.getDenominator() == 0) { 
            return "Infinite" 
        } else { 
            return value.toSimpleString(true) 
        } 
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_WHITE_BALANCE, ["Auto", "Preset", "Daylight", "Incandescence", "Florescence", "Cloudy", "SpeedLight"])
    }

    public func getCcdSensitivityDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_CCD_SENSITIVITY, ["ISO80", "null", "ISO160", "null", "ISO320", "ISO100"])
    }

    public func getImageAdjustmentDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_IMAGE_ADJUSTMENT, ["Normal", "Bright +", "Bright -", "Contrast +", "Contrast -"])
    }

    public func getColorModeDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_COLOR_MODE, 1, ["Color", "Monochrome"])
    }

    public func getQualityDescription(): ?String {
        return getIndexedDescription(NikonType1MakernoteDirectory.TAG_QUALITY, 1, ["VGA Basic", "VGA Normal", "VGA Fine", "SXGA Basic", "SXGA Normal", "SXGA Fine"])
    }
}
