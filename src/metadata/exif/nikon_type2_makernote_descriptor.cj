/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonType2MakernoteDescriptor <: TagDescriptor<NikonType2MakernoteDirectory> {

    public init(directory: NikonType2MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x000D => return getProgramShiftDescription()
            case 0x000E => return getExposureDifferenceDescription()
            case 0x0084 => return getLensDescription()
            case 0x0092 => return getHueAdjustmentDescription()
            case 0x008D => return getColorModeDescription()
            case 0x0012 => return getAutoFlashCompensationDescription()
            case 0x0017 => return getFlashExposureCompensationDescription()
            case 0x0018 => return getFlashBracketCompensationDescription()
            case 0x001c => return getExposureTuningDescription()
            case 0x008B => return getLensStopsDescription()
            case 0x001e => return getColorSpaceDescription()
            case 0x0022 => return getActiveDLightingDescription()
            case 0x002a => return getVignetteControlDescription()
            case 0x0002 => return getIsoSettingDescription()
            case 0x0086 => return getDigitalZoomDescription()
            case 0x0087 => return getFlashUsedDescription()
            case 0x0088 => return getAutoFocusPositionDescription()
            case 0x0001 => return getFirmwareVersionDescription()
            case 0x0083 => return getLensTypeDescription()
            case 0x0089 => return getShootingModeDescription()
            case 0x0093 => return getNEFCompressionDescription()
            case 0x00B1 => return getHighISONoiseReductionDescription()
            case 0x00B6 => return getPowerUpTimeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getPowerUpTimeDescription(): ?String {
        let valuees = _directory.getByteArray(NikonType2MakernoteDirectory.TAG_POWER_UP_TIME)
        if (valuees.isNone()) {
            return None
        }
        let values = valuees.getOrThrow()
        let year = Int32(values[0]) * 256 + Int32(values[1])
        return "${year.format("04")}:${values[2].format("02")}:${values[3].format("02")} ${values[4].format("02")}:${values[5].format("02")}:${values[6].format("02")}"
    }

    public func getHighISONoiseReductionDescription(): ?String {
        return getIndexedDescription(NikonType2MakernoteDirectory.TAG_HIGH_ISO_NOISE_REDUCTION, ["Off", "Minimal", "Low", "null", "Normal", "null", "High"])
    }

    public func getFlashUsedDescription(): ?String {
        return getIndexedDescription(NikonType2MakernoteDirectory.TAG_FLASH_USED, ["Flash Not Used", "Manual Flash", "null", "Flash Not Ready", "null", "null", "null", "External Flash", "Fired, Commander Mode", "Fired, TTL Mode"])
    }

    public func getNEFCompressionDescription(): ?String {
        return getIndexedDescription(NikonType2MakernoteDirectory.TAG_NEF_COMPRESSION, 1, ["Lossy (Type 1)", "null", "Uncompressed", "null", "null", "null", "Lossless", "Lossy (Type 2)"])
    }

    public func getShootingModeDescription(): ?String {
        return getBitFlagDescription(NikonType2MakernoteDirectory.TAG_SHOOTING_MODE, [["Single Frame", "Continuous"], "Delay", Option<String>.None, "PC Control", "Exposure Bracketing", "Auto ISO", "White-Balance Bracketing", "IR Control"])
    }

    public func getLensTypeDescription(): ?String {
        return getBitFlagDescription(NikonType2MakernoteDirectory.TAG_LENS_TYPE, [["AF", "MF"], "D", "G", "VR"])
    }

    public func getColorSpaceDescription(): ?String {
        return getIndexedDescription(NikonType2MakernoteDirectory.TAG_COLOR_SPACE, 1, ["sRGB", "Adobe RGB"])
    }

    public func getActiveDLightingDescription(): ?String {
        let valuees = _directory.getInteger(NikonType2MakernoteDirectory.TAG_ACTIVE_D_LIGHTING)
        if (valuees.isNone()) {
            return None
        }
        let value = valuees.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "Light"
            case 3 => return "Normal"
            case 5 => return "High"
            case 7 => return "Extra High"
            case 0xffff => return "Auto"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getVignetteControlDescription(): ?String {
        let valuees = _directory.getInteger(NikonType2MakernoteDirectory.TAG_VIGNETTE_CONTROL)
        if (valuees.isNone()) {
            return None
        }
        let value = valuees.getOrThrow()
        match (value) {
            case 0 => return "Off"
            case 1 => return "Low"
            case 3 => return "Normal"
            case 5 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAutoFocusPositionDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(NikonType2MakernoteDirectory.TAG_AF_FOCUS_POSITION)){
            if (Int64(values.size) != 4 || values[0] != 0 || values[2] != 0 || values[3] != 0) {
                if(let Some(v) <- _directory.getString(NikonType2MakernoteDirectory.TAG_AF_FOCUS_POSITION)){
                    return "Unknown (${v})"
                }
                return "Unknown (null)"
            }
            match (values[1]) {
                case 0 => return "Centre"
                case 1 => return "Top"
                case 2 => return "Bottom"
                case 3 => return "Left"
                case 4 => return "Right"
                case _ => return "Unknown (" + "${values[1]}" + ")"
            }
        }
        return None
    }

    public func getDigitalZoomDescription(): ?String {
        let values = _directory.getRational(NikonType2MakernoteDirectory.TAG_DIGITAL_ZOOM)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return if (value.intValue() == 1) { "No digital zoom" } else { (value.toSimpleString(true)) + "x digital zoom" }
    }

    public func getProgramShiftDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_PROGRAM_SHIFT)
    }

    public func getExposureDifferenceDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_EXPOSURE_DIFFERENCE)
    }

    public func getAutoFlashCompensationDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_AUTO_FLASH_COMPENSATION)
    }

    public func getFlashExposureCompensationDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_FLASH_EXPOSURE_COMPENSATION)
    }

    public func getFlashBracketCompensationDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_FLASH_BRACKET_COMPENSATION)
    }

    public func getExposureTuningDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_EXPOSURE_TUNING)
    }

    public func getLensStopsDescription(): ?String {
        return getEVDescription(NikonType2MakernoteDirectory.TAG_LENS_STOPS)
    }

    private func getEVDescription(tagType: Int32): ?String {
        let values = _directory.getIntArray(tagType)
        if (values.isNone() || values.getOrThrow().size < 2) {
            return None
        }
        let value = values.getOrThrow()
        if (value.size < 3 || value[2] == 0) {
            return None
        }
        let ev = Float64(value[0] * value[1] / value[2])
        return OtherUtil.decimalFormat(ev,"0.##") + " EV"
    }

    public func getIsoSettingDescription(): ?String {
        if(let Some(value) <-_directory.getIntArray(NikonType2MakernoteDirectory.TAG_ISO_1)){
            if (value[0] != 0 || value[1] == 0) {
                if(let Some(v) <- _directory.getString(NikonType2MakernoteDirectory.TAG_ISO_1)){
                    return "Unknown (${v})"
                }else{
                    return "Unknown (null)"
                }
                
            }
            return "ISO " + "${value[1]}"
        }
        return None
    }

    public func getLensDescription(): ?String {
        return getLensSpecificationDescription(NikonType2MakernoteDirectory.TAG_LENS)
    }

    public func getLensFocusDistance(): ?String {
        if(let Some(values) <- (_directory as NikonType2MakernoteDirectory).getOrThrow().getDecryptedIntArray(NikonType2MakernoteDirectory.TAG_LENS_DATA)){
            if (values.size < 11) {
                return None
            }
            return "${OtherUtil.decimalFormatMath(getDistanceInMeters(values[10]),"0.##")}m"
        }
        return None
    }

    public func getHueAdjustmentDescription(): ?String {
        return getFormattedString(NikonType2MakernoteDirectory.TAG_CAMERA_HUE_ADJUSTMENT, "%s degrees")
    }

    public func getColorModeDescription(): ?String {
        let value = _directory.getString(NikonType2MakernoteDirectory.TAG_CAMERA_COLOR_MODE)
        return if (value.isNone()) { None } else { if (value.getOrThrow().startsWith("MODE1")) { "Mode I (sRGB)" } else { "${value.getOrThrow()}" } }
    }

    public func getFirmwareVersionDescription(): ?String {
        return getVersionBytesDescription(NikonType2MakernoteDirectory.TAG_FIRMWARE_VERSION, 2)
    }

    private func getDistanceInMeters(val: Int32): Float64 {
        var tempval = val
        if (tempval < 0) {
            tempval += 256
        }
        return 0.01 * pow(10.0, Float64(tempval) / 40.0)
    }
}
