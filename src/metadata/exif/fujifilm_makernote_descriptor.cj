/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class FujifilmMakernoteDescriptor <: TagDescriptor<FujifilmMakernoteDirectory> {

    public init(directory: FujifilmMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getMakernoteVersionDescription()
            case 0x1001 => return getSharpnessDescription()
            case 0x1002 => return getWhiteBalanceDescription()
            case 0x1003 => return getColorSaturationDescription()
            case 0x1004 => return getToneDescription()
            case 0x1006 => return getContrastDescription()
            case 0x100b => return getNoiseReductionDescription()
            case 0x100e => return getHighIsoNoiseReductionDescription()
            case 0x1010 => return getFlashModeDescription()
            case 0x1011 => return getFlashExposureValueDescription()
            case 0x1020 => return getMacroDescription()
            case 0x1021 => return getFocusModeDescription()
            case 0x1030 => return getSlowSyncDescription()
            case 0x1031 => return getPictureModeDescription()
            case 0x1033 => return getExrAutoDescription()
            case 0x1034 => return getExrModeDescription()
            case 0x1100 => return getAutoBracketingDescription()
            case 0x1210 => return getFinePixColorDescription()
            case 0x1300 => return getBlurWarningDescription()
            case 0x1301 => return getFocusWarningDescription()
            case 0x1302 => return getAutoExposureWarningDescription()
            case 0x1400 => return getDynamicRangeDescription()
            case 0x1401 => return getFilmModeDescription()
            case 0x1402 => return getDynamicRangeSettingDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getMakernoteVersionDescription(): ?String {
        return getVersionBytesDescription(FujifilmMakernoteDirectory.TAG_MAKERNOTE_VERSION, 2)
    }

    public func getSharpnessDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_SHARPNESS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 1 => return "Softest"
            case 2 => return "Soft"
            case 3 => return "Normal"
            case 4 => return "Hard"
            case 5 => return "Hardest"
            case 0x82 => return "Medium Soft"
            case 0x84 => return "Medium Hard"
            case 0x8000 => return "Film Simulation"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getWhiteBalanceDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_WHITE_BALANCE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Auto"
            case 0x100 => return "Daylight"
            case 0x200 => return "Cloudy"
            case 0x300 => return "Daylight Fluorescent"
            case 0x301 => return "Day White Fluorescent"
            case 0x302 => return "White Fluorescent"
            case 0x303 => return "Warm White Fluorescent"
            case 0x304 => return "Living Room Warm White Fluorescent"
            case 0x400 => return "Incandescence"
            case 0x500 => return "Flash"
            case 0xf00 => return "Custom White Balance"
            case 0xf01 => return "Custom White Balance 2"
            case 0xf02 => return "Custom White Balance 3"
            case 0xf03 => return "Custom White Balance 4"
            case 0xf04 => return "Custom White Balance 5"
            case 0xff0 => return "Kelvin"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getColorSaturationDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_COLOR_SATURATION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Normal"
            case 0x080 => return "Medium High"
            case 0x100 => return "High"
            case 0x180 => return "Medium Low"
            case 0x200 => return "Low"
            case 0x300 => return "None (B&W)"
            case 0x301 => return "B&W Green Filter"
            case 0x302 => return "B&W Yellow Filter"
            case 0x303 => return "B&W Blue Filter"
            case 0x304 => return "B&W Sepia"
            case 0x8000 => return "Film Simulation"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getToneDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_TONE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Normal"
            case 0x080 => return "Medium High"
            case 0x100 => return "High"
            case 0x180 => return "Medium Low"
            case 0x200 => return "Low"
            case 0x300 => return "None (B&W)"
            case 0x8000 => return "Film Simulation"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getContrastDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_CONTRAST)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Normal"
            case 0x100 => return "High"
            case 0x300 => return "Low"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getNoiseReductionDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_NOISE_REDUCTION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x040 => return "Low"
            case 0x080 => return "Normal"
            case 0x100 => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getHighIsoNoiseReductionDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_HIGH_ISO_NOISE_REDUCTION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Normal"
            case 0x100 => return "Strong"
            case 0x200 => return "Weak"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashModeDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_FLASH_MODE, ["Auto", "On", "Off", "Red-eye Reduction", "External"])
    }

    public func getFlashExposureValueDescription(): ?String {
        let values = _directory.getRational(FujifilmMakernoteDirectory.TAG_FLASH_EV)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return value.toSimpleString(false) + " EV (Apex)" 
    }

    public func getMacroDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_MACRO, ["Off", "On"])
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_FOCUS_MODE, ["Auto Focus", "Manual Focus"])
    }

    public func getSlowSyncDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_SLOW_SYNC, ["Off", "On"])
    }

    public func getPictureModeDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_PICTURE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Auto"
            case 0x001 => return "Portrait scene"
            case 0x002 => return "Landscape scene"
            case 0x003 => return "Macro"
            case 0x004 => return "Sports scene"
            case 0x005 => return "Night scene"
            case 0x006 => return "Program AE"
            case 0x007 => return "Natural Light"
            case 0x008 => return "Anti-blur"
            case 0x009 => return "Beach & Snow"
            case 0x00a => return "Sunset"
            case 0x00b => return "Museum"
            case 0x00c => return "Party"
            case 0x00d => return "Flower"
            case 0x00e => return "Text"
            case 0x00f => return "Natural Light & Flash"
            case 0x010 => return "Beach"
            case 0x011 => return "Snow"
            case 0x012 => return "Fireworks"
            case 0x013 => return "Underwater"
            case 0x014 => return "Portrait with Skin Correction"
            case 0x016 => return "Panorama"
            case 0x017 => return "Night (Tripod)"
            case 0x018 => return "Pro Low-light"
            case 0x019 => return "Pro Focus"
            case 0x01b => return "Dog Face Detection"
            case 0x01c => return "Cat Face Detection"
            case 0x100 => return "Aperture priority AE"
            case 0x200 => return "Shutter priority AE"
            case 0x300 => return "Manual exposure"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getExrAutoDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_EXR_AUTO, ["Auto", "Manual"])
    }

    public func getExrModeDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_EXR_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x100 => return "HR (High Resolution)"
            case 0x200 => return "SN (Signal to Noise Priority)"
            case 0x300 => return "DR (Dynamic Range Priority)"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAutoBracketingDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_AUTO_BRACKETING, ["Off", "On", "No Flash & Flash"])
    }

    public func getFinePixColorDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_FINE_PIX_COLOR)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x00 => return "Standard"
            case 0x10 => return "Chrome"
            case 0x30 => return "B&W"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getBlurWarningDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_BLUR_WARNING, ["No Blur Warning", "Blur warning"])
    }

    public func getFocusWarningDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_FOCUS_WARNING, ["Good Focus", "Out Of Focus"])
    }

    public func getAutoExposureWarningDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_AUTO_EXPOSURE_WARNING, ["AE Good", "Over Exposed"])
    }

    public func getDynamicRangeDescription(): ?String {
        return getIndexedDescription(FujifilmMakernoteDirectory.TAG_DYNAMIC_RANGE, 1, ["Standard", "null", "Wide"])
    }

    public func getFilmModeDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_FILM_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "F0/Standard (Provia) "
            case 0x100 => return "F1/Studio Portrait"
            case 0x110 => return "F1a/Studio Portrait Enhanced Saturation"
            case 0x120 => return "F1b/Studio Portrait Smooth Skin Tone (Astia)"
            case 0x130 => return "F1c/Studio Portrait Increased Sharpness"
            case 0x200 => return "F2/Fujichrome (Velvia)"
            case 0x300 => return "F3/Studio Portrait Ex"
            case 0x400 => return "F4/Velvia"
            case 0x500 => return "Pro Neg. Std"
            case 0x501 => return "Pro Neg. Hi"
            case 0x600 => return "Classic Chrome"
            case 0x700 => return "Eterna"
            case 0x800 => return "Classic Negative"
            case 0x900 => return "Bleach Bypass"
            case 0xa00 => return "Nostalgic Neg"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getDynamicRangeSettingDescription(): ?String {
        let values = _directory.getInteger(FujifilmMakernoteDirectory.TAG_DYNAMIC_RANGE_SETTING)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x000 => return "Auto (100-400%)"
            case 0x001 => return "Manual"
            case 0x100 => return "Standard (100%)"
            case 0x200 => return "Wide 1 (230%)"
            case 0x201 => return "Wide 2 (400%)"
            case 0x8000 => return "Film Simulation"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }
}
