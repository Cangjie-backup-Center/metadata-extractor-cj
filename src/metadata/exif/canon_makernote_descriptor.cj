/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CanonMakernoteDescriptor <: TagDescriptor<CanonMakernoteDirectory> {

    public init(directory: CanonMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x000C =>
                return getSerialNumberDescription()
            case 0xC11C =>
                return getFlashActivityDescription()
            case 0xC112 =>
                return getFocusTypeDescription()
            case 0xC10C =>
                return getDigitalZoomDescription()
            case 0xC109 =>
                return getRecordModeDescription()
            case 0xC103 =>
                return getQualityDescription()
            case 0xC101 =>
                return getMacroModeDescription()
            case 0xC102 =>
                return getSelfTimerDelayDescription()
            case 0xC104 =>
                return getFlashModeDescription()
            case 0xC105 =>
                return getContinuousDriveModeDescription()
            case 0xC107 =>
                return getFocusMode1Description()
            case 0xC10A =>
                return getImageSizeDescription()
            case 0xC10B =>
                return getEasyShootingModeDescription()
            case 0xC10D =>
                return getContrastDescription()
            case 0xC10E =>
                return getSaturationDescription()
            case 0xC10F =>
                return getSharpnessDescription()
            case 0xC110 =>
                return getIsoDescription()
            case 0xC111 =>
                return getMeteringModeDescription()
            case 0xC113 =>
                return getAfPointSelectedDescription()
            case 0xC114 =>
                return getExposureModeDescription()
            case 0xC116 =>
                return getLensTypeDescription()
            case 0xC117 =>
                return getLongFocalLengthDescription()
            case 0xC118 =>
                return getShortFocalLengthDescription()
            case 0xC119 =>
                return getFocalUnitsPerMillimetreDescription()
            case 0xC11D =>
                return getFlashDetailsDescription()
            case 0xC120 =>
                return getFocusMode2Description()
            case 0xC207 =>
                return getWhiteBalanceDescription()
            case 0xC20E =>
                return getAfPointUsedDescription()
            case 0xC20F =>
                return getFlashBiasDescription()
            case 0xD20A =>
                return getTagAfPointsInFocus()
            case 0xC11A =>
                return getMaxApertureDescription()
            case 0xC11B =>
                return getMinApertureDescription()
            case 0xC11E =>
                return getFocusContinuousDescription()
            case 0xC11F =>
                return getAESettingDescription()
            case 0xC121 =>
                return getDisplayApertureDescription()
            case 0xC125 =>
                return getSpotMeteringModeDescription()
            case 0xC126 =>
                return getPhotoEffectDescription()
            case 0xC127 =>
                return getManualFlashOutputDescription()
            case 0xC129 =>
                return getColorToneDescription()
            case 0xC12D =>
                return getSRawQualityDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getSerialNumberDescription(): ?String {
        let values = _directory.getInteger(CanonMakernoteDirectory.TAG_CANON_SERIAL_NUMBER)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let ori = "${OtherUtil.hexadecimalFormat((value >> 8) & 0xFF,4)}${OtherUtil.decimalFormatInt32(value & 0xFF,5)}"
        return ori.replace("0X", "")
    }

    public func getFlashBiasDescription(): ?String {
        var values = _directory.getInteger(FocalLength.TAG_FLASH_BIAS)
        if (values.isNone()) {
            return None
        }
        var value = values.getOrThrow()
        var isNegative: Bool = false
        if (value > 0xF000) {
            isNegative = true
            value = 0xFFFF - value
            value++
        }
        if (isNegative) {
            return "-" + "${OtherUtil.decimalFormatMath(Float64(value)/32.0,"0.#")}" + " EV"
        } else{
            return "" + "${OtherUtil.decimalFormatMath(Float64(value)/32.0,"0.#")}" + " EV"
        }
    }

    public func getAfPointUsedDescription(): ?String {
        let values = _directory.getInteger(FocalLength.TAG_AF_POINT_USED)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if ((value & 0x7) == 0) {
            return "Right"
        } else if ((value & 0x7) == 1) {
            return "Centre"
        } else if ((value & 0x7) == 2) {
            return "Left"
        } else {
            return "Unknown (" + "${value}" + ")"
        }
    }

    public func getTagAfPointsInFocus(): ?String {
        let values = _directory.getInteger(AFInfo.TAG_AF_POINTS_IN_FOCUS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let sb = StringBuilder()
        for (i in 0..16) {
            if ((value & 1 << i) != 0) {
                if (sb.size != 0) {
                    sb.append(r',')
                }
                sb.append(i)
            }
        }
        return if (sb.size == 0) { "None" } else { sb.toString() }
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(
            FocalLength.TAG_WHITE_BALANCE,
            ["Auto", "Sunny", "Cloudy", "Tungsten", "Florescent", "Flash", "Custom"]
        )
    }

    public func getFocusMode2Description(): ?String {
        return getIndexedDescription(CameraSettings.TAG_FOCUS_MODE_2, ["Single", "Continuous"])
    }

    public func getFlashDetailsDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_FLASH_DETAILS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (((value >> 14) & 1) != 0) {
            return "External E-TTL"
        }
        if (((value >> 13) & 1) != 0) {
            return "Internal flash"
        }
        if (((value >> 11) & 1) != 0) {
            return "FP sync used"
        }
        if (((value >> 4) & 1) != 0) {
            return "FP sync enabled"
        }
        return "Unknown (" + "${value}" + ")"
    }

    public func getFocalUnitsPerMillimetreDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_FOCAL_UNITS_PER_MM)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value != 0) {
            return "${value}"
        } else {
            return ""
        }
    }

    public func getShortFocalLengthDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_SHORT_FOCAL_LENGTH)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let units = getFocalUnitsPerMillimetreDescription()
        return "${value}" + " " + units.getOrThrow()
    }

    public func getLongFocalLengthDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_LONG_FOCAL_LENGTH)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let units = getFocalUnitsPerMillimetreDescription()
        return "${value}" + " " + units.getOrThrow()
    }

    public func getExposureModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_EXPOSURE_MODE, ["Easy shooting", "Program", "Tv-priority", "Av-priority", "Manual", "A-DEP"])
    }

    public func getLensTypeDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_LENS_TYPE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (_lensTypeById.contains(value)) {
            return _lensTypeById.get(value).getOrThrow()
        } else {
            return "Unknown (${value})"
        }
    }

    public func getMaxApertureDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_MAX_APERTURE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value > 512) {
            return "Unknown (${value})"
        }
        return getFStopDescription(exp(decodeCanonEv(value) * log(2.0) / 2.0))
    }

    public func getMinApertureDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_MIN_APERTURE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value > 512) {
            return "Unknown (${value})"
        }
        return getFStopDescription(exp(decodeCanonEv(value) * log(2.0) / 2.0))
    }

    public func getAfPointSelectedDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_AF_POINT_SELECTED,0x3000, ["None (MF)", "Auto selected", "Right", "Centre", "Left"])
    }

    public func getMeteringModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_METERING_MODE, 3,["Evaluative", "Partial", "Centre weighted"])
    }

    public func getIsoDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_ISO)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        let canonMask: Int32 = 0x4000
        if ((value & canonMask) != 0) {
            return "${(value & !canonMask)}"
        }
        match (value) {
            case 0 => return "Not specified (see ISOSpeedRatings tag)"
            case 15 => return "Auto"
            case 16 => return "50"
            case 17 => return "100"
            case 18 => return "200"
            case 19 => return "400"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSharpnessDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_SHARPNESS)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0xFFFF => return "Low"
            case 0x000 => return "Normal"
            case 0x001 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSaturationDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_SATURATION)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0xFFFF => return "Low"
            case 0x000 => return "Normal"
            case 0x001 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getContrastDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_CONTRAST)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0xFFFF => return "Low"
            case 0x000 => return "Normal"
            case 0x001 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getEasyShootingModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_EASY_SHOOTING_MODE, ["Full auto", "Manual", "Landscape", "Fast shutter", "Slow shutter", "Night", "B&W", "Sepia", "Portrait", "Sports", "Macro / Closeup", "Pan focus"])
    }

    public func getImageSizeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_IMAGE_SIZE, ["Large", "Medium", "Small"])
    }

    public func getFocusMode1Description(): ?String {
        return getIndexedDescription(CameraSettings.TAG_FOCUS_MODE_1, ["One-shot", "AI Servo", "AI Focus", "Manual Focus", "Single", "Continuous", "Manual Focus"])
    }

    public func getContinuousDriveModeDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_CONTINUOUS_DRIVE_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => 
                let delay = _directory.getInteger(CameraSettings.TAG_SELF_TIMER_DELAY)
                if (delay == 0) {
                    return "Single shot"
                } else {
                    return "Single shot with self-timer"
                }
            case 1 => return "Continuous"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashModeDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_FLASH_MODE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "No flash fired"
            case 1 => return "Auto"
            case 2 => return "On"
            case 3 => return "Red-eye reduction"
            case 4 => return "Slow-synchro"
            case 5 => return "Auto and red-eye reduction"
            case 6 => return "On and red-eye reduction"
            case 16 =>
                return "External flash"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getSelfTimerDelayDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_SELF_TIMER_DELAY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value == 0) {
            return "Self timer not used"
        } else {
            return OtherUtil.decimalFormat(Float64(value) * 0.1, "0.##")  + " sec"
        }
    }

    public func getMacroModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_MACRO_MODE, 1, ["Macro", "Normal"])
    }

    public func getQualityDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_QUALITY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case -1 => return "n/a"
            case 1 => return "Economy"
            case 2 => return "Normal"
            case 3 => return "Fine"
            case 4 => return "RAW"
            case 5 => return "Superfine"
            case 7 => return "CRAW"
            case 130 => return "Normal Movie"
            case 1131 => return "Movie (2)"
            case _ => return "Unknown (${value})"
        }
    }

    public func getDigitalZoomDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_DIGITAL_ZOOM, ["No digital zoom", "2x", "4x"])
    }

    public func getRecordModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_RECORD_MODE, 1, ["JPEG", "CRW+THM", "AVI+THM", "TIF", "TIF+JPEG", "CR2", "CR2+JPEG", "null", "MOV", "MP4"])
    }

    public func getFocusTypeDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_FOCUS_TYPE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 =>
                return "Manual"
            case 1 =>
                return "Auto"
            case 3 =>
                return "Close-up (Macro)"
            case 8 =>
                return "Locked (Pan Mode)"
            case _ =>
                return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFlashActivityDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_FLASH_ACTIVITY, ["Flash did not fire", "Flash fired"])
    }

    public func getFocusContinuousDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_FOCUS_CONTINUOUS, 0,
            ["Single", "Continuous", "null", "null", "null", "null", "null", "null", "Manual"])
    }

    public func getAESettingDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_AE_SETTING, 0,
            ["Normal AE", "Exposure Compensation", "AE Lock", "AE Lock + Exposure Comp.", "No AE"])
    }

    public func getDisplayApertureDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_DISPLAY_APERTURE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value == 0xFFFF) {
            return "${value}"
        }
        return getFStopDescription(Float64(value) / 10.0)
    }

    public func getSpotMeteringModeDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_SPOT_METERING_MODE, 0,
            ["Center", "AF Point"])
    }

    public func getPhotoEffectDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_PHOTO_EFFECT)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 =>
                return "Off"
            case 1 =>
                return "Vivid"
            case 2 =>
                return "Neutral"
            case 3 =>
                return "Smooth"
            case 4 =>
                return "Sepia"
            case 5 =>
                return "B&W"
            case 6 =>
                return "Custom"
            case 100 =>
                return "My Color Data"
            case _=>
                return "Unknown (" + "${value}" + ")"
        }
    }

    public func getManualFlashOutputDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_MANUAL_FLASH_OUTPUT)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 =>
                return "n/a"
            case 0x500 =>
                return "Full"
            case 0x502 =>
                return "Medium"
            case 0x504 =>
                return "Low"
            case 0x7fff =>
                return "n/a"   // (EOS models)
            case _=>
                return "Unknown (" + "${value}" + ")"
        }
    }

    public func getColorToneDescription(): ?String {
        let values = _directory.getInteger(CameraSettings.TAG_COLOR_TONE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        if (value == 0x7fff) {
            return "n/a"
        } else {
            return "${value}"
        }
    }

    public func getSRawQualityDescription(): ?String {
        return getIndexedDescription(CameraSettings.TAG_SRAW_QUALITY, 0, ["n/a", "sRAW1 (mRAW)", "sRAW2 (sRAW)"])
    }

    private func decodeCanonEv(vals: Int32): Float64 {
        var val = vals
        var sign = 1
        if (val < 0) {
            val = -val
            sign = -1
        }

        var frac = val & 0x1f
        val -= frac
        if (frac == 0x0c){
            frac = 0x20 / 3
        } else if (frac == 0x14) {
            frac = 0x40 / 3
        }
        return Float64(sign) * Float64((val + frac)) / Float64(0x20)
    }

    private static let _lensTypeById: HashMap<Int32, String> = HashMap<Int32, String>()

    static init() {
        _lensTypeById.add(1, "Canon EF 50mm f/1.8")
        _lensTypeById.add(2, "Canon EF 28mm f/2.8")
        _lensTypeById.add(3, "Canon EF 135mm f/2.8 Soft")
        _lensTypeById.add(4, "Canon EF 35-105mm f/3.5-4.5 or Sigma Lens")
        _lensTypeById.add(5, "Canon EF 35-70mm f/3.5-4.5")
        _lensTypeById.add(6, "Canon EF 28-70mm f/3.5-4.5 or Sigma or Tokina Lens")
        _lensTypeById.add(7, "Canon EF 100-300mm f/5.6L")
        _lensTypeById.add(8, "Canon EF 100-300mm f/5.6 or Sigma or Tokina Lens")
        _lensTypeById.add(9, "Canon EF 70-210mm f/4")
        _lensTypeById.add(10, "Canon EF 50mm f/2.5 Macro or Sigma Lens")
        _lensTypeById.add(11, "Canon EF 35mm f/2")
        _lensTypeById.add(13, "Canon EF 15mm f/2.8 Fisheye")
        _lensTypeById.add(14, "Canon EF 50-200mm f/3.5-4.5L")
        _lensTypeById.add(15, "Canon EF 50-200mm f/3.5-4.5")
        _lensTypeById.add(16, "Canon EF 35-135mm f/3.5-4.5")
        _lensTypeById.add(17, "Canon EF 35-70mm f/3.5-4.5A")
        _lensTypeById.add(18, "Canon EF 28-70mm f/3.5-4.5")
        _lensTypeById.add(20, "Canon EF 100-200mm f/4.5A")
        _lensTypeById.add(21, "Canon EF 80-200mm f/2.8L")
        _lensTypeById.add(22, "Canon EF 20-35mm f/2.8L or Tokina Lens")
        _lensTypeById.add(23, "Canon EF 35-105mm f/3.5-4.5")
        _lensTypeById.add(24, "Canon EF 35-80mm f/4-5.6 Power Zoom")
        _lensTypeById.add(25, "Canon EF 35-80mm f/4-5.6 Power Zoom")
        _lensTypeById.add(26, "Canon EF 100mm f/2.8 Macro or Other Lens")
        _lensTypeById.add(27, "Canon EF 35-80mm f/4-5.6")
        _lensTypeById.add(28, "Canon EF 80-200mm f/4.5-5.6 or Tamron Lens")
        _lensTypeById.add(29, "Canon EF 50mm f/1.8 II")
        _lensTypeById.add(30, "Canon EF 35-105mm f/4.5-5.6")
        _lensTypeById.add(31, "Canon EF 75-300mm f/4-5.6 or Tamron Lens")
        _lensTypeById.add(32, "Canon EF 24mm f/2.8 or Sigma Lens")
        _lensTypeById.add(33, "Voigtlander or Carl Zeiss Lens")
        _lensTypeById.add(35, "Canon EF 35-80mm f/4-5.6")
        _lensTypeById.add(36, "Canon EF 38-76mm f/4.5-5.6")
        _lensTypeById.add(37, "Canon EF 35-80mm f/4-5.6 or Tamron Lens")
        _lensTypeById.add(38, "Canon EF 80-200mm f/4.5-5.6")
        _lensTypeById.add(39, "Canon EF 75-300mm f/4-5.6")
        _lensTypeById.add(40, "Canon EF 28-80mm f/3.5-5.6")
        _lensTypeById.add(41, "Canon EF 28-90mm f/4-5.6")
        _lensTypeById.add(42, "Canon EF 28-200mm f/3.5-5.6 or Tamron Lens")
        _lensTypeById.add(43, "Canon EF 28-105mm f/4-5.6")
        _lensTypeById.add(44, "Canon EF 90-300mm f/4.5-5.6")
        _lensTypeById.add(45, "Canon EF-S 18-55mm f/3.5-5.6 [II]")
        _lensTypeById.add(46, "Canon EF 28-90mm f/4-5.6")
        _lensTypeById.add(47, "Zeiss Milvus 35mm f/2 or 50mm f/2")
        _lensTypeById.add(48, "Canon EF-S 18-55mm f/3.5-5.6 IS")
        _lensTypeById.add(49, "Canon EF-S 55-250mm f/4-5.6 IS")
        _lensTypeById.add(50, "Canon EF-S 18-200mm f/3.5-5.6 IS")
        _lensTypeById.add(51, "Canon EF-S 18-135mm f/3.5-5.6 IS")
        _lensTypeById.add(52, "Canon EF-S 18-55mm f/3.5-5.6 IS II")
        _lensTypeById.add(53, "Canon EF-S 18-55mm f/3.5-5.6 III")
        _lensTypeById.add(54, "Canon EF-S 55-250mm f/4-5.6 IS II")
        _lensTypeById.add(94, "Canon TS-E 17mm f/4L")
        _lensTypeById.add(95, "Canon TS-E 24.0mm f/3.5 L II")
        _lensTypeById.add(124, "Canon MP-E 65mm f/2.8 1-5x Macro Photo")
        _lensTypeById.add(125, "Canon TS-E 24mm f/3.5L")
        _lensTypeById.add(126, "Canon TS-E 45mm f/2.8")
        _lensTypeById.add(127, "Canon TS-E 90mm f/2.8")
        _lensTypeById.add(129, "Canon EF 300mm f/2.8L")
        _lensTypeById.add(130, "Canon EF 50mm f/1.0L")
        _lensTypeById.add(131, "Canon EF 28-80mm f/2.8-4L or Sigma Lens")
        _lensTypeById.add(132, "Canon EF 1200mm f/5.6L")
        _lensTypeById.add(134, "Canon EF 600mm f/4L IS")
        _lensTypeById.add(135, "Canon EF 200mm f/1.8L")
        _lensTypeById.add(136, "Canon EF 300mm f/2.8L")
        _lensTypeById.add(137, "Canon EF 85mm f/1.2L or Sigma or Tamron Lens")
        _lensTypeById.add(138, "Canon EF 28-80mm f/2.8-4L")
        _lensTypeById.add(139, "Canon EF 400mm f/2.8L")
        _lensTypeById.add(140, "Canon EF 500mm f/4.5L")
        _lensTypeById.add(141, "Canon EF 500mm f/4.5L")
        _lensTypeById.add(142, "Canon EF 300mm f/2.8L IS")
        _lensTypeById.add(143, "Canon EF 500mm f/4L IS or Sigma Lens")
        _lensTypeById.add(144, "Canon EF 35-135mm f/4-5.6 USM")
        _lensTypeById.add(145, "Canon EF 100-300mm f/4.5-5.6 USM")
        _lensTypeById.add(146, "Canon EF 70-210mm f/3.5-4.5 USM")
        _lensTypeById.add(147, "Canon EF 35-135mm f/4-5.6 USM")
        _lensTypeById.add(148, "Canon EF 28-80mm f/3.5-5.6 USM")
        _lensTypeById.add(149, "Canon EF 100mm f/2 USM")
        _lensTypeById.add(150, "Canon EF 14mm f/2.8L or Sigma Lens")
        _lensTypeById.add(151, "Canon EF 200mm f/2.8L")
        _lensTypeById.add(152, "Canon EF 300mm f/4L IS or Sigma Lens")
        _lensTypeById.add(153, "Canon EF 35-350mm f/3.5-5.6L or Sigma or Tamron Lens")
        _lensTypeById.add(154, "Canon EF 20mm f/2.8 USM or Zeiss Lens")
        _lensTypeById.add(155, "Canon EF 85mm f/1.8 USM")
        _lensTypeById.add(156, "Canon EF 28-105mm f/3.5-4.5 USM or Tamron Lens")
        _lensTypeById.add(160, "Canon EF 20-35mm f/3.5-4.5 USM or Tamron or Tokina Lens")
        _lensTypeById.add(161, "Canon EF 28-70mm f/2.8L or Sigma or Tamron Lens")
        _lensTypeById.add(162, "Canon EF 200mm f/2.8L")
        _lensTypeById.add(163, "Canon EF 300mm f/4L")
        _lensTypeById.add(164, "Canon EF 400mm f/5.6L")
        _lensTypeById.add(165, "Canon EF 70-200mm f/2.8 L")
        _lensTypeById.add(166, "Canon EF 70-200mm f/2.8 L + 1.4x")
        _lensTypeById.add(167, "Canon EF 70-200mm f/2.8 L + 2x")
        _lensTypeById.add(168, "Canon EF 28mm f/1.8 USM or Sigma Lens")
        _lensTypeById.add(169, "Canon EF 17-35mm f/2.8L or Sigma Lens")
        _lensTypeById.add(170, "Canon EF 200mm f/2.8L II")
        _lensTypeById.add(171, "Canon EF 300mm f/4L")
        _lensTypeById.add(172, "Canon EF 400mm f/5.6L or Sigma Lens")
        _lensTypeById.add(173, "Canon EF 180mm Macro f/3.5L or Sigma Lens")
        _lensTypeById.add(174, "Canon EF 135mm f/2L or Other Lens")
        _lensTypeById.add(175, "Canon EF 400mm f/2.8L")
        _lensTypeById.add(176, "Canon EF 24-85mm f/3.5-4.5 USM")
        _lensTypeById.add(177, "Canon EF 300mm f/4L IS")
        _lensTypeById.add(178, "Canon EF 28-135mm f/3.5-5.6 IS")
        _lensTypeById.add(179, "Canon EF 24mm f/1.4L")
        _lensTypeById.add(180, "Canon EF 35mm f/1.4L or Other Lens")
        _lensTypeById.add(181, "Canon EF 100-400mm f/4.5-5.6L IS + 1.4x or Sigma Lens")
        _lensTypeById.add(182, "Canon EF 100-400mm f/4.5-5.6L IS + 2x or Sigma Lens")
        _lensTypeById.add(183, "Canon EF 100-400mm f/4.5-5.6L IS or Sigma Lens")
        _lensTypeById.add(184, "Canon EF 400mm f/2.8L + 2x")
        _lensTypeById.add(185, "Canon EF 600mm f/4L IS")
        _lensTypeById.add(186, "Canon EF 70-200mm f/4L")
        _lensTypeById.add(187, "Canon EF 70-200mm f/4L + 1.4x")
        _lensTypeById.add(188, "Canon EF 70-200mm f/4L + 2x")
        _lensTypeById.add(189, "Canon EF 70-200mm f/4L + 2.8x")
        _lensTypeById.add(190, "Canon EF 100mm f/2.8 Macro USM")
        _lensTypeById.add(191, "Canon EF 400mm f/4 DO IS")
        _lensTypeById.add(193, "Canon EF 35-80mm f/4-5.6 USM")
        _lensTypeById.add(194, "Canon EF 80-200mm f/4.5-5.6 USM")
        _lensTypeById.add(195, "Canon EF 35-105mm f/4.5-5.6 USM")
        _lensTypeById.add(196, "Canon EF 75-300mm f/4-5.6 USM")
        _lensTypeById.add(197, "Canon EF 75-300mm f/4-5.6 IS USM")
        _lensTypeById.add(198, "Canon EF 50mm f/1.4 USM or Zeiss Lens")
        _lensTypeById.add(199, "Canon EF 28-80mm f/3.5-5.6 USM")
        _lensTypeById.add(200, "Canon EF 75-300mm f/4-5.6 USM")
        _lensTypeById.add(201, "Canon EF 28-80mm f/3.5-5.6 USM")
        _lensTypeById.add(202, "Canon EF 28-80mm f/3.5-5.6 USM IV")
        _lensTypeById.add(208, "Canon EF 22-55mm f/4-5.6 USM")
        _lensTypeById.add(209, "Canon EF 55-200mm f/4.5-5.6")
        _lensTypeById.add(210, "Canon EF 28-90mm f/4-5.6 USM")
        _lensTypeById.add(211, "Canon EF 28-200mm f/3.5-5.6 USM")
        _lensTypeById.add(212, "Canon EF 28-105mm f/4-5.6 USM")
        _lensTypeById.add(213, "Canon EF 90-300mm f/4.5-5.6 USM or Tamron Lens")
        _lensTypeById.add(214, "Canon EF-S 18-55mm f/3.5-5.6 USM")
        _lensTypeById.add(215, "Canon EF 55-200mm f/4.5-5.6 II USM")
        _lensTypeById.add(217, "Tamron AF 18-270mm f/3.5-6.3 Di II VC PZD")
        _lensTypeById.add(224, "Canon EF 70-200mm f/2.8L IS")
        _lensTypeById.add(225, "Canon EF 70-200mm f/2.8L IS + 1.4x")
        _lensTypeById.add(226, "Canon EF 70-200mm f/2.8L IS + 2x")
        _lensTypeById.add(227, "Canon EF 70-200mm f/2.8L IS + 2.8x")
        _lensTypeById.add(228, "Canon EF 28-105mm f/3.5-4.5 USM")
        _lensTypeById.add(229, "Canon EF 16-35mm f/2.8L")
        _lensTypeById.add(230, "Canon EF 24-70mm f/2.8L")
        _lensTypeById.add(231, "Canon EF 17-40mm f/4L")
        _lensTypeById.add(232, "Canon EF 70-300mm f/4.5-5.6 DO IS USM")
        _lensTypeById.add(233, "Canon EF 28-300mm f/3.5-5.6L IS")
        _lensTypeById.add(234, "Canon EF-S 17-85mm f/4-5.6 IS USM or Tokina Lens")
        _lensTypeById.add(235, "Canon EF-S 10-22mm f/3.5-4.5 USM")
        _lensTypeById.add(236, "Canon EF-S 60mm f/2.8 Macro USM")
        _lensTypeById.add(237, "Canon EF 24-105mm f/4L IS")
        _lensTypeById.add(238, "Canon EF 70-300mm f/4-5.6 IS USM")
        _lensTypeById.add(239, "Canon EF 85mm f/1.2L II")
        _lensTypeById.add(240, "Canon EF-S 17-55mm f/2.8 IS USM")
        _lensTypeById.add(241, "Canon EF 50mm f/1.2L")
        _lensTypeById.add(242, "Canon EF 70-200mm f/4L IS")
        _lensTypeById.add(243, "Canon EF 70-200mm f/4L IS + 1.4x")
        _lensTypeById.add(244, "Canon EF 70-200mm f/4L IS + 2x")
        _lensTypeById.add(245, "Canon EF 70-200mm f/4L IS + 2.8x")
        _lensTypeById.add(246, "Canon EF 16-35mm f/2.8L II")
        _lensTypeById.add(247, "Canon EF 14mm f/2.8L II USM")
        _lensTypeById.add(248, "Canon EF 200mm f/2L IS or Sigma Lens")
        _lensTypeById.add(249, "Canon EF 800mm f/5.6L IS")
        _lensTypeById.add(250, "Canon EF 24mm f/1.4L II or Sigma Lens")
        _lensTypeById.add(251, "Canon EF 70-200mm f/2.8L IS II USM")
        _lensTypeById.add(252, "Canon EF 70-200mm f/2.8L IS II USM + 1.4x")
        _lensTypeById.add(253, "Canon EF 70-200mm f/2.8L IS II USM + 2x")
        _lensTypeById.add(254, "Canon EF 100mm f/2.8L Macro IS USM")
        _lensTypeById.add(255, "Sigma 24-105mm f/4 DG OS HSM | A or Other Sigma Lens")
        _lensTypeById.add(488, "Canon EF-S 15-85mm f/3.5-5.6 IS USM")
        _lensTypeById.add(489, "Canon EF 70-300mm f/4-5.6L IS USM")
        _lensTypeById.add(490, "Canon EF 8-15mm f/4L Fisheye USM")
        _lensTypeById.add(491, "Canon EF 300mm f/2.8L IS II USM")
        _lensTypeById.add(492, "Canon EF 400mm f/2.8L IS II USM")
        _lensTypeById.add(493, "Canon EF 500mm f/4L IS II USM or EF 24-105mm f4L IS USM")
        _lensTypeById.add(494, "Canon EF 600mm f/4.0L IS II USM")
        _lensTypeById.add(495, "Canon EF 24-70mm f/2.8L II USM")
        _lensTypeById.add(496, "Canon EF 200-400mm f/4L IS USM")
        _lensTypeById.add(499, "Canon EF 200-400mm f/4L IS USM + 1.4x")
        _lensTypeById.add(502, "Canon EF 28mm f/2.8 IS USM")
        _lensTypeById.add(503, "Canon EF 24mm f/2.8 IS USM")
        _lensTypeById.add(504, "Canon EF 24-70mm f/4L IS USM")
        _lensTypeById.add(505, "Canon EF 35mm f/2 IS USM")
        _lensTypeById.add(506, "Canon EF 400mm f/4 DO IS II USM")
        _lensTypeById.add(507, "Canon EF 16-35mm f/4L IS USM")
        _lensTypeById.add(508, "Canon EF 11-24mm f/4L USM")
        _lensTypeById.add(747, "Canon EF 100-400mm f/4.5-5.6L IS II USM")
        _lensTypeById.add(750, "Canon EF 35mm f/1.4L II USM")
        _lensTypeById.add(4142, "Canon EF-S 18-135mm f/3.5-5.6 IS STM")
        _lensTypeById.add(4143, "Canon EF-M 18-55mm f/3.5-5.6 IS STM or Tamron Lens")
        _lensTypeById.add(4144, "Canon EF 40mm f/2.8 STM")
        _lensTypeById.add(4145, "Canon EF-M 22mm f/2 STM")
        _lensTypeById.add(4146, "Canon EF-S 18-55mm f/3.5-5.6 IS STM")
        _lensTypeById.add(4147, "Canon EF-M 11-22mm f/4-5.6 IS STM")
        _lensTypeById.add(4148, "Canon EF-S 55-250mm f/4-5.6 IS STM")
        _lensTypeById.add(4149, "Canon EF-M 55-200mm f/4.5-6.3 IS STM")
        _lensTypeById.add(4150, "Canon EF-S 10-18mm f/4.5-5.6 IS STM")
        _lensTypeById.add(4152, "Canon EF 24-105mm f/3.5-5.6 IS STM")
        _lensTypeById.add(4153, "Canon EF-M 15-45mm f/3.5-6.3 IS STM")
        _lensTypeById.add(4154, "Canon EF-S 24mm f/2.8 STM")
        _lensTypeById.add(4156, "Canon EF 50mm f/1.8 STM")
        _lensTypeById.add(36912, "Canon EF-S 18-135mm f/3.5-5.6 IS USM")
        _lensTypeById.add(65535, "N/A")
    }
}