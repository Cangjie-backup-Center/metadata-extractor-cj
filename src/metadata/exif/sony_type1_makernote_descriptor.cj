/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyType1MakernoteDescriptor <: TagDescriptor<SonyType1MakernoteDirectory> {

    public init(directory: SonyType1MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0102 => return getImageQualityDescription()
            case 0x0104 => return getFlashExposureCompensationDescription()
            case 0x0105 => return getTeleconverterDescription()
            case 0x0115 => return getWhiteBalanceDescription()
            case 0xb021 => return getColorTemperatureDescription()
            case 0xb023 => return getSceneModeDescription()
            case 0xb024 => return getZoneMatchingDescription()
            case 0xb025 => return getDynamicRangeOptimizerDescription()
            case 0xb026 => return getImageStabilizationDescription()
            case 0xb029 => return getColorModeDescription()
            case 0xb040 => return getMacroDescription()
            case 0xb041 => return getExposureModeDescription()
            case 0xb047 => return getJpegQualityDescription()
            case 0xb04b => return getAntiBlurDescription()
            case 0xb04e => return getLongExposureNoiseReductionDescription()
            case 0x2009 => return getHighIsoNoiseReductionDescription()
            case 0x200e => return getPictureEffectDescription()
            case 0x200f => return getSoftSkinEffectDescription()
            case 0x2011 => return getVignettingCorrectionDescription()
            case 0x2012 => return getLateralChromaticAberrationDescription()
            case 0x2013 => return getDistortionCorrectionDescription()
            case 0x2016 => return getAutoPortraitFramedDescription()
            case 0x201b => return getFocusModeDescription()
            case 0x201e => return getAFPointSelectedDescription()
            case 0xb001 => return getSonyModelIdDescription()
            case 0xb043 => return getAFModeDescription()
            case 0xb044 => return getAFIlluminatorDescription()
            case 0xb048 => return getFlashLevelDescription()
            case 0xb049 => return getReleaseModeDescription()
            case 0xb04a => return getSequenceNumberDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getImageQualityDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_IMAGE_QUALITY, ["RAW", "Super Fine", "Fine", "Standard", "Economy", "Extra Fine", "RAW + JPEG", "Compressed RAW", "Compressed RAW + JPEG"])
    }

    public func getFlashExposureCompensationDescription(): ?String {
        return getFormattedInt(SonyType1MakernoteDirectory.TAG_FLASH_EXPOSURE_COMP, "%d EV")
    }

    public func getTeleconverterDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_TELECONVERTER)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x00 => return "None"
            case 0x48 => return "Minolta/Sony AF 2x APO (D)"
            case 0x50 => return "Minolta AF 2x APO II"
            case 0x60 => return "Minolta AF 2x APO"
            case 0x88 => return "Minolta/Sony AF 1.4x APO (D)"
            case 0x90 => return "Minolta AF 1.4x APO II"
            case 0xa0 => return "Minolta AF 1.4x APO"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getWhiteBalanceDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_WHITE_BALANCE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0x00 => return "Auto"
            case 0x01 => return "Color Temperature/Color Filter"
            case 0x10 => return "Daylight"
            case 0x20 => return "Cloudy"
            case 0x30 => return "Shade"
            case 0x40 => return "Tungsten"
            case 0x50 => return "Flash"
            case 0x60 => return "Fluorescent"
            case 0x70 => return "Custom"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getColorTemperatureDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_COLOR_TEMPERATURE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let kelvin = (Int64(value >> 8) & 0x00FF0000) | ((Int64(value) & 0xFF000000) >> 24)
        return "${kelvin} K"
    }

    public func getZoneMatchingDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_ZONE_MATCHING, ["ISO Setting Used", "High Key", "Low Key"])
    }

    public func getDynamicRangeOptimizerDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_DYNAMIC_RANGE_OPTIMISER)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "Standard"
            case 2 => return "Advanced Auto"
            case 3 => return "Auto"
            case 8 => return "Advanced LV1"
            case 9 => return "Advanced LV2"
            case 10 => return "Advanced LV3"
            case 11 => return "Advanced LV4"
            case 12 => return "Advanced LV5"
            case 16 => return "LV1"
            case 17 => return "LV2"
            case 18 => return "LV3"
            case 19 => return "LV4"
            case 20 => return "LV5"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getImageStabilizationDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_IMAGE_STABILISATION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "On"
            case _ => return "N/A"
        }
    }

    public func getColorModeDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_COLOR_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Standard"
            case 1 => return "Vivid"
            case 2 => return "Portrait"
            case 3 => return "Landscape"
            case 4 => return "Sunset"
            case 5 => return "Night Portrait"
            case 6 => return "Black & White"
            case 7 => return "Adobe RGB"
            case 12 | 100 => return "Neutral"
            case 13 | 101 => return "Clear"
            case 14 | 102 => return "Deep"
            case 15 | 103 => return "Light"
            case 16 => return "Autumn"
            case 17 => return "Sepia"
            case 104 => return "Night View"
            case 105 => return "Autumn Leaves"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getMacroDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_MACRO)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "On"
            case 2 => return "Magnifying Glass/Super Macro"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getExposureModeDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_EXPOSURE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Program"
            case 1 => return "Portrait"
            case 2 => return "Beach"
            case 3 => return "Sports"
            case 4 => return "Snow"
            case 5 => return "Landscape"
            case 6 => return "Auto"
            case 7 => return "Aperture Priority"
            case 8 => return "Shutter Priority"
            case 9 => return "Night Scene / Twilight"
            case 10 => return "Hi-Speed Shutter"
            case 11 => return "Twilight Portrait"
            case 12 => return "Soft Snap/Portrait"
            case 13 => return "Fireworks"
            case 14 => return "Smile Shutter"
            case 15 => return "Manual"
            case 18 => return "High Sensitivity"
            case 19 => return "Macro"
            case 20 => return "Advanced Sports Shooting"
            case 29 => return "Underwater"
            case 33 => return "Food"
            case 34 => return "Panorama"
            case 35 => return "Handheld Night Shot"
            case 36 => return "Anti MotionBlur"
            case 37 => return "Pet"
            case 38 => return "Backlight Correction HDR"
            case 39 => return "Superior Auto"
            case 40 => return "Background Defocus"
            case 41 => return "Soft Skin"
            case 42 => return "3D Image"
            case 43 => return "Food"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getJpegQualityDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_JPEG_QUALITY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Normal"
            case 1 => return "Fine"
            case 2 => return "Extra Fine"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAntiBlurDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_ANTI_BLUR)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "On (Continuous)"
            case 2 => return "On (Shooting)"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getLongExposureNoiseReductionDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_LONG_EXPOSURE_NOISE_REDUCTION_OR_FOCUS_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "On"
            case 0xFFFF => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getHighIsoNoiseReductionDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_HIGH_ISO_NOISE_REDUCTION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "On"
            case 2 => return "Normal"
            case 3 => return "High"
            case 0x100 => return "Auto"
            case 0xffff => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getPictureEffectDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_PICTURE_EFFECT)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "Toy Camera"
            case 2 => return "Pop Color"
            case 3 => return "Posterization"
            case 4 => return "Posterization B/W"
            case 5 => return "Retro Photo"
            case 6 => return "Soft High Key"
            case 7 => return "Partial Color (red)"
            case 8 => return "Partial Color (green)"
            case 9 => return "Partial Color (blue)"
            case 10 => return "Partial Color (yellow)"
            case 13 => return "High Contrast Monochrome"
            case 16 => return "Toy Camera (normal)"
            case 17 => return "Toy Camera (cool)"
            case 18 => return "Toy Camera (warm)"
            case 19 => return "Toy Camera (green)"
            case 20 => return "Toy Camera (magenta)"
            case 32 => return "Soft Focus (low)"
            case 33 => return "Soft Focus"
            case 34 => return "Soft Focus (high)"
            case 48 => return "Miniature (auto)"
            case 49 => return "Miniature (top)"
            case 50 => return "Miniature (middle horizontal)"
            case 51 => return "Miniature (bottom)"
            case 52 => return "Miniature (left)"
            case 53 => return "Miniature (middle vertical)"
            case 54 => return "Miniature (right)"
            case 64 => return "HDR Painting (low)"
            case 65 => return "HDR Painting"
            case 66 => return "HDR Painting (high)"
            case 80 => return "Rich-tone Monochrome"
            case 97 => return "Water Color"
            case 98 => return "Water Color 2"
            case 112 => return "Illustration (low)"
            case 113 => return "Illustration"
            case 114 => return "Illustration (high)"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSoftSkinEffectDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_SOFT_SKIN_EFFECT, ["Off", "Low", "Mid", "High"])
    }

    public func getVignettingCorrectionDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_VIGNETTING_CORRECTION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 2 => return "Auto"
            case -1 => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getLateralChromaticAberrationDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_LATERAL_CHROMATIC_ABERRATION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 2 => return "Auto"
            case -1 => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getDistortionCorrectionDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_DISTORTION_CORRECTION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 2 => return "Auto"
            case -1 => return "N/A"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAutoPortraitFramedDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_AUTO_PORTRAIT_FRAMED, ["No", "Yes"])
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_FOCUS_MODE, ["Manual", "null", "AF-A", "AF-C", "AF-S", "null", "DMF", "AF-D"])
    }

    public func getAFPointSelectedDescription(): ?String {
        return getIndexedDescription(SonyType1MakernoteDirectory.TAG_AF_POINT_SELECTED, ["Auto", "Center", "Top", "Upper-right", "Right", "Lower-right", "Bottom", "Lower-left", "Left", "Upper-left	", "Far Right", "Far Left", "Upper-middle", "Near Right", "Lower-middle", "Near Left", "Upper Far Right", "Lower Far Right", "Lower Far Left", "Upper Far Left"])
    }

    public func getSonyModelIdDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_SONY_MODEL_ID)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 2 => return "DSC-R1"
            case 256 => return "DSLR-A100"
            case 257 => return "DSLR-A900"
            case 258 => return "DSLR-A700"
            case 259 => return "DSLR-A200"
            case 260 => return "DSLR-A350"
            case 261 => return "DSLR-A300"
            case 262 => return "DSLR-A900 (APS-C mode)"
            case 263 => return "DSLR-A380/A390"
            case 264 => return "DSLR-A330"
            case 265 => return "DSLR-A230"
            case 266 => return "DSLR-A290"
            case 269 => return "DSLR-A850"
            case 270 => return "DSLR-A850 (APS-C mode)"
            case 273 => return "DSLR-A550"
            case 274 => return "DSLR-A500"
            case 275 => return "DSLR-A450"
            case 278 => return "NEX-5"
            case 279 => return "NEX-3"
            case 280 => return "SLT-A33"
            case 281 => return "SLT-A55V"
            case 282 => return "DSLR-A560"
            case 283 => return "DSLR-A580"
            case 284 => return "NEX-C3"
            case 285 => return "SLT-A35"
            case 286 => return "SLT-A65V"
            case 287 => return "SLT-A77V"
            case 288 => return "NEX-5N"
            case 289 => return "NEX-7"
            case 290 => return "NEX-VG20E"
            case 291 => return "SLT-A37"
            case 292 => return "SLT-A57"
            case 293 => return "NEX-F3"
            case 294 => return "SLT-A99V"
            case 295 => return "NEX-6"
            case 296 => return "NEX-5R"
            case 297 => return "DSC-RX100"
            case 298 => return "DSC-RX1"
            case 299 => return "NEX - VG900"
            case 300 => return "NEX - VG30E"
            case 302 => return "ILCE - 3000 / ILCE - 3500"
            case 303 => return "SLT - A58"
            case 305 => return "NEX - 3N"
            case 306 => return "ILCE-7"
            case 307 => return "NEX-5N"
            case 308 => return "DSC-RX100M2"
            case 309 => return "DSC-RX10"
            case 310 => return "DSC-RX1R"
            case 311 => return "ILCE-7R"
            case 312 => return "ILCE-6000"
            case 313 => return "ILCE-5000"
            case 317 => return "DSC-RX100M3"
            case 318 => return "ILCE-7S"
            case 319 => return "ILCA-77M2"
            case 339 => return "ILCE-5100"
            case 340 => return "ILCE-7M2"
            case 341 => return "DSC-RX100M4"
            case 342 => return "DSC-RX10M2"
            case 344 => return "DSC-RX1RM2"
            case 346 => return "ILCE-QX1"
            case 347 => return "ILCE-7RM2"
            case 350 => return "ILCE-7SM2"
            case 353 => return "ILCA-68"
            case 354 => return "ILCA-99M2"
            case 355 => return "DSC-RX100M5"
            case 356 => return "DSC-RX100M5A"
            case 357 => return "ILCE-6300"
            case 358 => return "ILCE-9"
            case 360 => return "ILCE-6500"
            case 362 => return "ILCE-7RM3"
            case 363 => return "ILCE-7M3"
            case 364 => return "DSC-RX0"
            case 365 => return "DSC-RX100M6"
            case 366 => return "DSC-RX100M7"
            case 367 => return "DSC-HX99"
            case 369 => return "DSC-RX100M5A"
            case 371 => return "ILCE-6400"
            case 372 => return "DSC-RX0M2"
            case 374 => return "DSC-RX100M7"
            case 375 => return "ILCE-7RM4"
            case 376 => return "ILCE-9M2"
            case 378 => return "ILCE-6600"
            case 379 => return "ILCE-6100"
            case 380 => return "ZV-1"
            case 381 => return "ILCE-7C"
            case 383 => return "ILCE-7SM3"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSceneModeDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_SCENE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Standard"
            case 1 => return "Portrait"
            case 2 => return "Text"
            case 3 => return "Night Scene"
            case 4 => return "Sunset"
            case 5 => return "Sports"
            case 6 => return "Landscape"
            case 7 => return "Night Portrait"
            case 8 => return "Macro"
            case 9 => return "Super Macro"
            case 16 => return "Auto"
            case 17 => return "Night View/Portrait"
            case 18 => return "Sweep Panorama"
            case 19 => return "Handheld Night Shot"
            case 20 => return "Anti Motion Blur"
            case 21 => return "Cont. Priority AE"
            case 22 => return "Auto+"
            case 23 => return "3D Sweep Panorama"
            case 24 => return "Superior Auto"
            case 25 => return "High Sensitivity"
            case 26 => return "Fireworks"
            case 27 => return "Food"
            case 28 => return "Pet"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAFModeDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_AF_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Default"
            case 1 => return "Multi"
            case 2 => return "Center"
            case 3 => return "Spot"
            case 4 => return "Flexible Spot"
            case 6 => return "Touch"
            case 14 => return "Manual Focus"
            case 15 => return "Face Detected"
            case 0xffff => return "n/a"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAFIlluminatorDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_AF_ILLUMINATOR)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "Auto"
            case 0xffff => return "n/a"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashLevelDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_FLASH_LEVEL)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case -32768 => return "Low"
            case -3 => return "-3/3"
            case -2 => return "-2/3"
            case -1 => return "-1/3"
            case 0 => return "Normal"
            case 1 => return "+1/3"
            case 2 => return "+2/3"
            case 3 => return "+3/3"
            case 128 => return "n/a"
            case 32767 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getReleaseModeDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_RELEASE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Normal"
            case 2 => return "Continuous"
            case 5 => return "Exposure Bracketing"
            case 6 => return "White Balance Bracketing"
            case 0xffff => return "n/a"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSequenceNumberDescription(): ?String {
        let values = _directory.getInteger(SonyType1MakernoteDirectory.TAG_RELEASE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Single"
            case 0xffff => return "n/a"
            case _ => return "${value}"
        }
    }
}
