/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CasioType1MakernoteDescriptor <: TagDescriptor<CasioType1MakernoteDirectory> {

    public init(directory: CasioType1MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getRecordingModeDescription()
            case 0x0002 => return getQualityDescription()
            case 0x0003 => return getFocusingModeDescription()
            case 0x0004 => return getFlashModeDescription()
            case 0x0005 => return getFlashIntensityDescription()
            case 0x0006 => return getObjectDistanceDescription()
            case 0x0007 => return getWhiteBalanceDescription()
            case 0x000A => return getDigitalZoomDescription()
            case 0x000B => return getSharpnessDescription()
            case 0x000C => return getContrastDescription()
            case 0x000D => return getSaturationDescription()
            case 0x0014 => return getCcdSensitivityDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getCcdSensitivityDescription(): ?String {
        let values = _directory.getInteger(CasioType1MakernoteDirectory.TAG_CCD_SENSITIVITY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 64 => return "Normal"
            case 125 => return "+1.0"
            case 250 => return "+2.0"
            case 244 => return "+3.0"
            case 80 => return "Normal (ISO 80 equivalent)"
            case 100 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSaturationDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_SATURATION, ["Normal", "Low", "High"])
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_CONTRAST, ["Normal", "Low", "High"])
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_SHARPNESS, ["Normal", "Soft", "Hard"])
    }

    public func getDigitalZoomDescription(): ?String {
        let values = _directory.getInteger(CasioType1MakernoteDirectory.TAG_DIGITAL_ZOOM)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x10000 => return "No digital zoom"
            case 0x10001 => return "2x digital zoom"
            case 0x20000 => return "2x digital zoom"
            case 0x40000 => return "4x digital zoom"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getWhiteBalanceDescription(): ?String {
        let values = _directory.getInteger(CasioType1MakernoteDirectory.TAG_WHITE_BALANCE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 1 => return "Auto"
            case 2 => return "Tungsten"
            case 3 => return "Daylight"
            case 4 => return "Florescent"
            case 5 => return "Shade"
            case 129 => return "Manual"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getObjectDistanceDescription(): ?String {
        let values = _directory.getInteger(CasioType1MakernoteDirectory.TAG_OBJECT_DISTANCE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return getFocalLengthDescription(Float64(value))
    }

    public func getFlashIntensityDescription(): ?String {
        let values = _directory.getInteger(CasioType1MakernoteDirectory.TAG_FLASH_INTENSITY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 11 => return "Weak"
            case 13 => return "Normal"
            case 15 => return "Strong"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashModeDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_FLASH_MODE, 1, ["Auto", "On", "Off", "Red eye reduction"])
    }

    public func getFocusingModeDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_FOCUSING_MODE, 2, ["Macro", "Auto focus", "Manual focus", "Infinity"])
    }

    public func getQualityDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_QUALITY, 1, ["Economy", "Normal", "Fine"])
    }

    public func getRecordingModeDescription(): ?String {
        return getIndexedDescription(CasioType1MakernoteDirectory.TAG_RECORDING_MODE, 1, ["Single shutter", "Panorama", "Night scene", "Portrait", "Landscape"])
    }
}
