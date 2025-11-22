/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusMakernoteDescriptor <: TagDescriptor<OlympusMakernoteDirectory> {
    
    private static let _class_Name = "OlympusMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getMakernoteVersionDescription()
            case 0x0101 => return getColorModeDescription()
            case 0x0102 => return getImageQuality1Description()
            case 0x0103 => return getImageQuality2Description()
            case 0x0200 => return getSpecialModeDescription()
            case 0x0201 => return getJpegQualityDescription()
            case 0x0202 => return getMacroModeDescription()
            case 0x0203 => return getBWModeDescription()
            case 0x0204 => return getDigitalZoomDescription()
            case 0x0205 => return getFocalPlaneDiagonalDescription()
            case 0x0207 => return getCameraTypeDescription()
            case 0x0209 => return getCameraIdDescription()
            case 0x0302 => return getOneTouchWbDescription()
            case 0x1000 => return getShutterSpeedDescription()
            case 0x1001 => return getIsoValueDescription()
            case 0x1002 => return getApertureValueDescription()
            case 0x1004 => return getFlashModeDescription()
            case 0x100A => return getFocusRangeDescription()
            case 0x100B => return getFocusModeDescription()
            case 0x100F => return getSharpnessDescription()
            case 0x1011 => return getColorMatrixDescription()
            case 0x1015 => return getWbModeDescription()
            case 0x1017 => return getRedBalanceDescription()
            case 0x1018 => return getBlueBalanceDescription()
            case 0x1029 => return getContrastDescription()
            case 0x1035 => return getPreviewImageValidDescription()
            case 0xf002 => return getExposureModeDescription()
            case 0xf003 => return getFlashModeCameraSettingDescription()
            case 0xf004 => return getWhiteBalanceDescription()
            case 0xf005 => return getImageSizeDescription()
            case 0xf006 => return getImageQualityDescription()
            case 0xf007 => return getShootingModeDescription()
            case 0xf008 => return getMeteringModeDescription()
            case 0xf009 => return getApexFilmSpeedDescription()
            case 0xf00a => return getApexShutterSpeedTimeDescription()
            case 0xf00b => return getApexApertureDescription()
            case 0xf00c => return getMacroModeCameraSettingDescription()
            case 0xf00d => return getDigitalZoomCameraSettingDescription()
            case 0xf00e => return getExposureCompensationDescription()
            case 0xf00f => return getBracketStepDescription()
            case 0xf011 => return getIntervalLengthDescription()
            case 0xf012 => return getIntervalNumberDescription()
            case 0xf013 => return getFocalLengthDescriptionIn()
            case 0xf014 => return getFocusDistanceDescription()
            case 0xf015 => return getFlashFiredDescription()
            case 0xf016 => return getDateDescription()
            case 0xf017 => return getTimeDescription()
            case 0xf018 => return getMaxApertureAtFocalLengthDescription()
            case 0xf01b => return getFileNumberMemoryDescription()
            case 0xf01c => return getLastFileNumberDescription()
            case 0xf01d => return getWhiteBalanceRedDescription()
            case 0xf01e => return getWhiteBalanceGreenDescription()
            case 0xf01f => return getWhiteBalanceBlueDescription()
            case 0xf020 => return getSaturationDescription()
            case 0xf021 => return getContrastCameraSettingDescription()
            case 0xf022 => return getSharpnessCameraSettingDescription()
            case 0xf023 => return getSubjectProgramDescription()
            case 0xf024 => return getFlashCompensationDescription()
            case 0xf025 => return getIsoSettingDescription()
            case 0xf026 => return getCameraModelDescription()
            case 0xf027 => return getIntervalModeDescription()
            case 0xf028 => return getFolderNameDescription()
            case 0xf029 => return getColorModeCameraSettingDescription()
            case 0xf02a => return getColorFilterDescription()
            case 0xf02b => return getBlackAndWhiteFilterDescription()
            case 0xf02c => return getInternalFlashDescription()
            case 0xf02d => return getApexBrightnessDescription()
            case 0xf02e => return getSpotFocusPointXCoordinateDescription()
            case 0xf02f => return getSpotFocusPointYCoordinateDescription()
            case 0xf030 => return getWideFocusZoneDescription()
            case 0xf031 => return getFocusModeCameraSettingDescription()
            case 0xf032 => return getFocusAreaDescription()
            case 0xf033 => return getDecSwitchPositionDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getExposureModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_EXPOSURE_MODE, ["P", "A", "S", "M"])
    }

    public func getFlashModeCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FLASH_MODE, ["Normal", "Red-eye reduction", "Rear flash sync", "Wireless"])
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_WHITE_BALANCE, ["Auto", "Daylight", "Cloudy", "Tungsten", "Custom", "Fluorescent", "Fluorescent 2", "Custom 2", "Custom 3"])
    }

    public func getImageSizeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_IMAGE_SIZE, ["2560 x 1920", "1600 x 1200", "1280 x 960", "640 x 480"])
    }

    public func getImageQualityDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_IMAGE_QUALITY, ["Raw", "Super Fine", "Fine", "Standard", "Economy", "Extra Fine"])
    }

    public func getShootingModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_SHOOTING_MODE, ["Single", "Continuous", "Self Timer", "Bracketing", "Interval", "UHS Continuous", "HS Continuous"])
    }

    public func getMeteringModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_METERING_MODE, ["Multi-Segment", "Centre Weighted", "Spot"])
    }

    public func getApexFilmSpeedDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_APEX_FILM_SPEED_VALUE)){
            let iso = pow((Float64(value / 8)) - 1.0, 2.0) * 3.125
            return OtherUtil.decimalFormat(iso, "0.##")
        }
        return None
    }

    public func getApexShutterSpeedTimeDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_APEX_SHUTTER_SPEED_TIME_VALUE)){
            let shutterSpeed = pow((Float64(49 - value)) / 8.0, 2.0)
            return (OtherUtil.decimalFormat(shutterSpeed, "0.###")) + " sec"
        }
        return None
    }

    public func getApexApertureDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_APEX_APERTURE_VALUE)){
            let fStop = pow((Float64(value / 16)) - 0.5, 2.0)
            return getFStopDescription(fStop)
        }
        return None        
    }

    public func getMacroModeCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_MACRO_MODE, ["Off", "On"])
    }

    public func getDigitalZoomCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_DIGITAL_ZOOM, ["Off", "Electronic magnification", "Digital zoom 2x"])
    }

    public func getExposureCompensationDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_EXPOSURE_COMPENSATION)){
            return  OtherUtil.decimalFormat(Float64(value)/ 3.0 - 2.0, "0.##") + " EV"
        }
        return None
    }

    public func getBracketStepDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_BRACKET_STEP, ["1/3 EV", "2/3 EV", "1 EV"])
    }

    public func getIntervalLengthDescription(): ?String {
        if (let Some(v) <- (_directory as OlympusMakernoteDirectory) && !v.isIntervalMode()) {
            return "N/A"
        }
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_INTERVAL_LENGTH)){
            return "${value} min"   
        }
        return None
    }

    public func getIntervalNumberDescription(): ?String {
        if (let Some(v) <- (_directory as OlympusMakernoteDirectory) && !v.isIntervalMode()) {
            return "N/A"
        }
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_INTERVAL_NUMBER)){
            return "${value} min"   
        }
        return None
    }

    public func getFocalLengthDescriptionIn(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_FOCAL_LENGTH)){
            return getFocalLengthDescription(Float64(value) / 256.0)
        }
        return None
    }

    public func getFocusDistanceDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_FOCUS_DISTANCE)){
            if(value == 0){
                return "Infinity"
            }else{
                return "${value} mm"
            }
        }
        return None
    }

    public func getFlashFiredDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FLASH_FIRED, ["No", "Yes"])
    }

    public func getDateDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_DATE)){
            let day = Int32(value & 255)
            let month = Int32((value >> 16) & 255)
            let year = Int32((value >> 8) & 255) + 1970
            if (!DateUtil.isValidDate(year, month, day)) {
                return "Invalid date"
            }
            return "${year}-${month+1}-${day}"
        }
        return None
    }

    public func getTimeDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_TIME)){
            let hours = Int32((value >> 8) & 255)
            let minutes = Int32((value >> 16) & 255)
            let seconds = Int32(value & 255)
            if (!DateUtil.isValidTime(hours, minutes, seconds)) {
                return "Invalid time"
            }
            return "${hours}:${minutes}:${seconds}"
        }
        return None
    }

    public func getMaxApertureAtFocalLengthDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_TIME)){
            let fStop = pow((Float64(value / 16)) - 0.5, 2.0)
            return getFStopDescription(fStop)
        }
        return None
    }

    public func getFileNumberMemoryDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FILE_NUMBER_MEMORY, ["Off", "On"])
    }

    public func getLastFileNumberDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_LAST_FILE_NUMBER)){
            if(value == 0){
                return "File Number Memory Off"
            }else{
                return "${value}"
            }
        }
        return None
    }

    public func getWhiteBalanceRedDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_WHITE_BALANCE_RED)){
            return OtherUtil.decimalFormat(Float64(value) / 256.0, "0.##")
        }
        return None
    }

    public func getWhiteBalanceGreenDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_WHITE_BALANCE_GREEN)){
            return OtherUtil.decimalFormat(Float64(value) / 256.0, "0.##")
        }
        return None
    }

    public func getWhiteBalanceBlueDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_WHITE_BALANCE_BLUE)){
            return OtherUtil.decimalFormat(Float64(value) / 256.0, "0.##")
        }
        return None
    }

    public func getSaturationDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_SATURATION)){
            return "${value - 3}"
        }
        return None
    }

    public func getContrastCameraSettingDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_CONTRAST)){
            return "${value - 3}"
        }
        return None
    }

    public func getSharpnessCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_SHARPNESS, ["Hard", "Normal", "Soft"])
    }

    public func getSubjectProgramDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_SUBJECT_PROGRAM, ["None", "Portrait", "Text", "Night Portrait", "Sunset", "Sports Action"])
    }

    public func getFlashCompensationDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_FLASH_COMPENSATION)){
            return OtherUtil.decimalFormat(Float64(value - 6) / 3.0, "0.##") + " EV"
        }
        return None
    }

    public func getIsoSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_ISO_SETTING, ["100", "200", "400", "800", "Auto", "64"])
    }

    public func getCameraModelDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_CAMERA_MODEL, ["DiMAGE 7", "DiMAGE 5", "DiMAGE S304", "DiMAGE S404", "DiMAGE 7i", "DiMAGE 7Hi", "DiMAGE A1", "DiMAGE S414"])
    }

    public func getIntervalModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_INTERVAL_MODE, ["Still Image", "Time Lapse Movie"])
    }

    public func getFolderNameDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FOLDER_NAME, ["Standard Form", "Data Form"])
    }

    public func getColorModeCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_COLOR_MODE, ["Natural Colour", "Black & White", "Vivid Colour", "Solarization", "AdobeRGB"])
    }

    public func getColorFilterDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_COLOR_FILTER)){
            return "${value - 3}"
        }
        return None
    }

    public func getBlackAndWhiteFilterDescription(): ?String {
        return super.getDescription(OlympusCameraSettings.TAG_BLACK_AND_WHITE_FILTER)
    }

    public func getInternalFlashDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_INTERNAL_FLASH, ["Did Not Fire", "Fired"])
    }

    public func getApexBrightnessDescription(): ?String {
        if(let Some(value) <- _directory.getLongObject(OlympusCameraSettings.TAG_APEX_BRIGHTNESS_VALUE)){
            return OtherUtil.decimalFormat(Float64(value) / 8.0 - 6.0 / 3.0, "0.##")
        }
        return None
    }

    public func getSpotFocusPointXCoordinateDescription(): ?String {
        return super.getDescription(OlympusCameraSettings.TAG_SPOT_FOCUS_POINT_X_COORDINATE)
    }

    public func getSpotFocusPointYCoordinateDescription(): ?String {
        return super.getDescription(OlympusCameraSettings.TAG_SPOT_FOCUS_POINT_Y_COORDINATE)
    }

    public func getWideFocusZoneDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_WIDE_FOCUS_ZONE, ["No Zone or AF Failed", "Center Zone (Horizontal Orientation)", "Center Zone (Vertical Orientation)", "Left Zone", "Right Zone"])
    }

    public func getFocusModeCameraSettingDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FOCUS_MODE, ["Auto Focus", "Manual Focus"])
    }

    public func getFocusAreaDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_FOCUS_AREA, ["Wide Focus (Normal)", "Spot Focus"])
    }

    public func getDecSwitchPositionDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettings.TAG_DEC_SWITCH_POSITION, ["Exposure", "Contrast", "Saturation", "Filter"])
    }

    public func getMakernoteVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusMakernoteDirectory.TAG_MAKERNOTE_VERSION, 2)
    }

    public func getImageQuality2Description(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_IMAGE_QUALITY_2, ["Raw", "Super Fine", "Fine", "Standard", "Extra Fine"])
    }

    public func getImageQuality1Description(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_IMAGE_QUALITY_1, ["Raw", "Super Fine", "Fine", "Standard", "Extra Fine"])
    }

    public func getColorModeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_COLOUR_MODE, ["Natural Colour", "Black & White", "Vivid Colour", "Solarization", "AdobeRGB"])
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_SHARPNESS, ["Normal", "Hard", "Soft"])
    }

    public func getColorMatrixDescription(): ?String {
        if(let Some(obj) <- _directory.getIntArray(OlympusMakernoteDirectory.TAG_COLOUR_MATRIX)){
            let sb = StringBuilder()
            for (i in 0..obj.size) {
                sb.append(Int16(obj[i]))
                if (i < (obj.size - 1)) {
                    sb.append(" ")
                }
            }
            if(sb.size == 0){
                return None
            }
            return sb.toString()
        }
        return None

    }

    public func getWbModeDescription(): ?String {
        if(let Some(obj) <- _directory.getIntArray(OlympusMakernoteDirectory.TAG_WB_MODE)){
            let val = "${obj[0]} ${obj[1]}"
            match(val){
                case "1 0" => return "Auto"
                case "1 2" => return "Auto (2)"
                case "1 4" => return "Auto (4)"
                case "2 2" => return "3000 Kelvin"
                case "2 3" => return "3700 Kelvin"
                case "2 4" => return "4000 Kelvin"
                case "2 5" => return "4500 Kelvin"
                case "2 6" => return "5500 Kelvin"
                case "2 7" => return "6500 Kelvin"
                case "2 8" => return "7500 Kelvin"
                case "3 0" => return "One-touch"
                case _ => return "Unknown ${val}"
            }
        }
        return None
    }

    public func getRedBalanceDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusMakernoteDirectory.TAG_RED_BALANCE)){
            let value = Int16(values[0])
            return "${Float64(value) / 256.0}"
        }
        return None
        
    }

    public func getBlueBalanceDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusMakernoteDirectory.TAG_BLUE_BALANCE)){
            let value = Int16(values[0])
            return "${Float64(value) / 256.0}"
        }
        return None
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_CONTRAST, ["High", "Normal", "Low"])
    }

    public func getPreviewImageValidDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_PREVIEW_IMAGE_VALID, ["No", "Yes"])
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_FOCUS_MODE, ["Auto", "Manual"])
    }

    public func getFocusRangeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_FOCUS_RANGE, ["Normal", "Macro"])
    }

    public func getFlashModeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_FLASH_MODE, ["On", "Off"])
    }

    public func getDigitalZoomDescription(): ?String {
        if(let Some(value) <- _directory.getRational(OlympusMakernoteDirectory.TAG_DIGITAL_ZOOM)){
            return value.toSimpleString(false)
        }
        return None
        
    }

    public func getFocalPlaneDiagonalDescription(): ?String {
        if(let Some(value) <- _directory.getRational(OlympusMakernoteDirectory.TAG_FOCAL_PLANE_DIAGONAL)){
            return OtherUtil.decimalFormat(value.doubleValue(), "0.###") + " mm"
        }
        return None
    }

    public func getCameraTypeDescription(): ?String {
        if(let Some(cameratype) <- _directory.getString(OlympusMakernoteDirectory.TAG_CAMERA_TYPE)){
            if (OlympusMakernoteDirectory.OlympusCameraTypes.contains(cameratype)) {
                return OlympusMakernoteDirectory.OlympusCameraTypes.get(cameratype)
            }
        }
        return None
    }

    public func getCameraIdDescription(): ?String {
        if(let Some(bytes) <- _directory.getByteArray(OlympusMakernoteDirectory.TAG_CAMERA_ID)){
            return String.fromUtf8(bytes)
        }
        return None
    }

    public func getOneTouchWbDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_ONE_TOUCH_WB, "Off", "On", "On (Preset)")
    }

    public func getShutterSpeedDescription(): ?String {
        return super.getShutterSpeedDescription(OlympusMakernoteDirectory.TAG_SHUTTER_SPEED_VALUE)
    }

    public func getIsoValueDescription(): ?String {
        if(let Some(value) <- _directory.getRational(OlympusMakernoteDirectory.TAG_ISO_VALUE)){
            return "${round(pow(2.0, value.doubleValue() - 5.0) * 100.0).format(".0")}"
        }
        return None
    }

    public func getApertureValueDescription(): ?String {
        if(let Some(aperture) <- _directory.getDoubleObject(OlympusMakernoteDirectory.TAG_APERTURE_VALUE)){
            let fStop = PhotographicConversions.apertureToFStop(aperture)
            return getFStopDescription(fStop)
        }
        return None
    }

    public func getMacroModeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_MACRO_MODE, ["Normal (no macro)", "Macro"])
    }

    public func getBWModeDescription(): ?String {
        return getIndexedDescription(OlympusMakernoteDirectory.TAG_BW_MODE, ["Off", "On"])
    }

    public func getJpegQualityDescription(): ?String {
        if (let Some(cameratype) <- _directory.getString(OlympusMakernoteDirectory.TAG_CAMERA_TYPE)) {
            if(let Some(value) <- _directory.getInteger(OlympusMakernoteDirectory.TAG_JPEG_QUALITY)){
                if ((cameratype.startsWith("SX") && !cameratype.startsWith("SX151")) || cameratype.startsWith("D4322")) {
                    match (value) {
                        case 0 => return "Standard Quality (Low)"
                        case 1 => return "High Quality (Normal)"
                        case 2 => return "Super High Quality (Fine)"
                        case 6 => return "RAW"
                        case _ => return "Unknown ( ${value} )"
                    }
                } else {
                    match (value) {
                        case 0 => return "Standard Quality (Low)"
                        case 1 => return "High Quality (Normal)"
                        case 2 => return "Super High Quality (Fine)"
                        case 4 => return "RAW"
                        case 5 => return "Medium-Fine"
                        case 6 => return "Small-Fine"
                        case 33 => return "Uncompressed"
                        case _ => return "Unknown ( ${value} )"
                    }
                }
            }
            return None
        } else {
            return getIndexedDescription(OlympusMakernoteDirectory.TAG_JPEG_QUALITY, 1,
                ["Standard Quality",
                "High Quality",
                "Super High Quality"])
        }
    }

    public func getSpecialModeDescription(): ?String {
        var obj = _directory.getObject(OlympusMakernoteDirectory.TAG_SPECIAL_MODE)
        if(!(obj is Unit) && let Some(values) <- (obj  as Array<Int32>)){
            if (Int64(values.size) < 1) {
                return ""
            }
            let desc = StringBuilder()
            match (values[0]) {
                case 0 => desc.append("Normal picture taking mode")
                case 1 => desc.append("Unknown picture taking mode")
                case 2 => desc.append("Fast picture taking mode")
                case 3 => desc.append("Panorama picture taking mode")
                case _ => desc.append("Unknown picture taking mode")
            }
            if (Int64(values.size) >= 2) {
                match (values[1]) {
                    case 0 => ()
                    case 1 => desc.append(" / 1st in a sequence")
                    case 2 => desc.append(" / 2nd in a sequence")
                    case 3 => desc.append(" / 3rd in a sequence")
                    case _ => desc.append(" / ")
                    desc.append(values[1])
                    desc.append("th in a sequence")
                }
            }
            if (Int64(values.size) >= 3) {
                match (values[2]) {
                    case 1 => desc.append(" / Left to right panorama direction")
                    case 2 => desc.append(" / Right to left panorama direction")
                    case 3 => desc.append(" / Bottom to top panorama direction")
                    case 4 => desc.append(" / Top to bottom panorama direction")
                    case _ => ()
                }
            }
            println(desc.toString())
            return desc.toString()
        }
        return None
    }
}
