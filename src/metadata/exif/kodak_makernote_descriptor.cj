/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class KodakMakernoteDescriptor <: TagDescriptor<KodakMakernoteDirectory> {

    public init(directory: KodakMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 9 => return getQualityDescription()
            case 10 => return getBurstModeDescription()
            case 27 => return getShutterModeDescription()
            case 56 => return getFocusModeDescription()
            case 64 => return getWhiteBalanceDescription()
            case 92 => return getFlashModeDescription()
            case 93 => return getFlashFiredDescription()
            case 102 => return getColorModeDescription()
            case 107 => return getSharpnessDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_SHARPNESS, ["Normal"])
    }

    public func getColorModeDescription(): ?String {
        let values = _directory.getInteger(KodakMakernoteDirectory.TAG_COLOR_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x001 | 0x2000 => return "B&W"
            case 0x002 | 0x4000 => return "Sepia"
            case 0x003 => return "B&W Yellow Filter"
            case 0x004 => return "B&W Red Filter"
            case 0x020 => return "Saturated Color"
            case 0x040 | 0x200 => return "Neutral Color"
            case 0x100 => return "Saturated Color"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashFiredDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_FLASH_FIRED, ["No", "Yes"])
    }

    public func getFlashModeDescription(): ?String {
        let values = _directory.getInteger(KodakMakernoteDirectory.TAG_FLASH_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x00 => return "Auto"
            case 0x10 | 0x01 => return "Fill Flash"
            case 0x20 | 0x02 => return "Off"
            case 0x40 | 0x03 => return "Red Eye"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_WHITE_BALANCE, ["Auto", "Flash", "Tungsten", "Daylight"])
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_FOCUS_MODE, ["Normal", "null", "Macro"])
    }

    public func getShutterModeDescription(): ?String {
        let values = _directory.getInteger(KodakMakernoteDirectory.TAG_SHUTTER_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Auto"
            case 8 => return "Aperture Priority"
            case 32 => return "Manual"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getBurstModeDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_BURST_MODE, ["Off", "On"])
    }

    public func getQualityDescription(): ?String {
        return getIndexedDescription(KodakMakernoteDirectory.TAG_QUALITY, 1, ["Fine", "Normal"])
    }
}
