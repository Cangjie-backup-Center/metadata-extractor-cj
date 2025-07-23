/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class PentaxMakernoteDescriptor <: TagDescriptor<PentaxMakernoteDirectory> {

    public init(directory: PentaxMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getCaptureModeDescription()
            case 0x0002 => return getQualityLevelDescription()
            case 0x0003 => return getFocusModeDescription()
            case 0x0004 => return getFlashModeDescription()
            case 0x0007 => return getWhiteBalanceDescription()
            case 0x000A => return getDigitalZoomDescription()
            case 0x000B => return getSharpnessDescription()
            case 0x000C => return getContrastDescription()
            case 0x000D => return getSaturationDescription()
            case 0x0014 => return getIsoSpeedDescription()
            case 0x0017 => return getColourDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getColourDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_COLOUR, 1, ["Normal", "Black & White", "Sepia"])
    }

    public func getIsoSpeedDescription(): ?String {
        let value = _directory.getInteger(PentaxMakernoteDirectory.TAG_ISO_SPEED) ?? return None
        match (value) {
            case 10 => return "ISO 100"
            case 16 => return "ISO 200"
            case 100 => return "ISO 100"
            case 200 => return "ISO 200"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSaturationDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_SATURATION, ["Normal", "Low", "High"])
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_CONTRAST, ["Normal", "Low", "High"])
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_SHARPNESS, ["Normal", "Soft", "Hard"])
    }

    public func getDigitalZoomDescription(): ?String {
        if(let Some(value) <- _directory.getFloatObject(PentaxMakernoteDirectory.TAG_DIGITAL_ZOOM)){
            if (value == 0.0) {
                return "Off"
            }
            return "${OtherUtil.decimalFormatMath(Float64(value),"0.#")}"
        }
        return None
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_WHITE_BALANCE, ["Auto", "Daylight", "Shade", "Tungsten", "Fluorescent", "Manual"])
    }

    public func getFlashModeDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_FLASH_MODE, 1, ["Auto", "Flash On", "null", "Flash Off", "null", "Red-eye Reduction"])
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_FOCUS_MODE, 2, ["Custom", "Auto"])
    }

    public func getQualityLevelDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_QUALITY_LEVEL, ["Good", "Better", "Best"])
    }

    public func getCaptureModeDescription(): ?String {
        return getIndexedDescription(PentaxMakernoteDirectory.TAG_CAPTURE_MODE, ["Auto", "Night-scene", "Manual", "null", "Multiple"])
    }
}
