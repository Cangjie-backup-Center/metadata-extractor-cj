/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class PanasonicMakernoteDescriptor <: TagDescriptor<PanasonicMakernoteDirectory> {

    public init(directory: PanasonicMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getQualityModeDescription()
            case 0x0002 => return getVersionDescription()
            case 0x0003 => return getWhiteBalanceDescription()
            case 0x0007 => return getFocusModeDescription()
            case 0x000f => return getAfAreaModeDescription()
            case 0x001a => return getImageStabilizationDescription()
            case 0x001C => return getMacroModeDescription()
            case 0x001F => return getRecordModeDescription()
            case 0x0020 => return getAudioDescription()
            case 0x0021 => return getUnknownDataDumpDescription()
            case 0x0028 => return getColorEffectDescription()
            case 0x0029 => return getUptimeDescription()
            case 0x002a => return getBurstModeDescription()
            case 0x002c => return getContrastModeDescription()
            case 0x002d => return getNoiseReductionDescription()
            case 0x002e => return getSelfTimerDescription()
            case 0x0030 => return getRotationDescription()
            case 0x0031 => return getAfAssistLampDescription()
            case 0x0032 => return getColorModeDescription()
            case 0x0034 => return getOpticalZoomModeDescription()
            case 0x0035 => return getConversionLensDescription()
            case 0x0039 => return getContrastDescription()
            case 0x003a => return getWorldTimeLocationDescription()
            case 0x003d => return getAdvancedSceneModeDescription()
            case 0x004e => return getDetectedFacesDescription()
            case 0x0059 => return getTransformDescription()
            case 0x8012 => return getTransform1Description()
            case 0x005d => return getIntelligentExposureDescription()
            case 0x0062 => return getFlashWarningDescription()
            case 0x0069 => return getCountryDescription()
            case 0x006b => return getStateDescription()
            case 0x006d => return getCityDescription()
            case 0x006f => return getLandmarkDescription()
            case 0x0070 => return getIntelligentResolutionDescription()
            case 0x0061 => return getRecognizedFacesDescription()
            case 0x8001 => return getSceneModeDescription()
            case 0x8007 => return getFlashFiredDescription()
            case 0x003b => return getTextStampDescription()
            case 0x003e => return getTextStamp1Description()
            case 0x8008 => return getTextStamp2Description()
            case 0x8009 => return getTextStamp3Description()
            case 0x8000 => return getMakernoteVersionDescription()
            case 0x0026 => return getExifVersionDescription()
            case 0x0025 => return getInternalSerialNumberDescription()
            case 0x0065 => return getTitleDescription()
            case 0x0045 => return getBracketSettingsDescription()
            case 0x0048 => return getFlashCurtainDescription()
            case 0x0049 => return getLongExposureNoiseReductionDescription()
            case 0x0066 => return getBabyNameDescription()
            case 0x0067 => return getLocationDescription()
            case 0x0060 => return getLensFirmwareVersionDescription()
            case 0x0079 => return getIntelligentDRangeDescription()
            case 0x007c => return getClearRetouchDescription()
            case 0x0089 => return getPhotoStyleDescription()
            case 0x008a => return getShadingCompensationDescription()
            case 0x008c => return getAccelerometerZDescription()
            case 0x008d => return getAccelerometerXDescription()
            case 0x008e => return getAccelerometerYDescription()
            case 0x008f => return getCameraOrientationDescription()
            case 0x0090 => return getRollAngleDescription()
            case 0x0091 => return getPitchAngleDescription()
            case 0x0093 => return getSweepPanoramaDirectionDescription()
            case 0x0096 => return getTimerRecordingDescription()
            case 0x009e => return getHDRDescription()
            case 0x009f => return getShutterTypeDescription()
            case 0x00ab => return getTouchAeDescription()
            case 0x0033 => return getBabyAgeDescription()
            case 0x8010 => return getBabyAge1Description()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getTextStampDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TEXT_STAMP, 1, ["Off", "On"])
    }

    public func getTextStamp1Description(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TEXT_STAMP_1, 1, ["Off", "On"])
    }

    public func getTextStamp2Description(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TEXT_STAMP_2, 1, ["Off", "On"])
    }

    public func getTextStamp3Description(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TEXT_STAMP_3, 1, ["Off", "On"])
    }

    public func getMacroModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_MACRO_MODE, 1, ["Off", "On"])
    }

    public func getFlashFiredDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_FLASH_FIRED, 1, ["Off", "On"])
    }

    public func getImageStabilizationDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_IMAGE_STABILIZATION, 2, ["On, Mode 1", "Off", "On, Mode 2"])
    }

    public func getAudioDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_AUDIO, 1, ["Off", "On"])
    }

    public func getTransformDescription(): ?String {
        return getTransformDescription(PanasonicMakernoteDirectory.TAG_TRANSFORM)
    }

    public func getTransform1Description(): ?String {
        return getTransformDescription(PanasonicMakernoteDirectory.TAG_TRANSFORM_1)
    }

    private func getTransformDescription(tag: Int32): ?String {
        let value = _directory.getByteArray(tag) ?? return None
        let reader = ByteArrayReader(value)
        try {
            let val1 = reader.getUInt16(0)
            let val2 = reader.getUInt16(2)
            if (val1 == -1 && val2 == 1) {
                return "Slim Low"
            }
            if (val1 == -3 && val2 == 2) {
                return "Slim High"
            }
            if (val1 == 0 && val2 == 0) {
                return "Off"
            }
            if (val1 == 1 && val2 == 1) {
                return "Stretch Low"
            }
            if (val1 == 3 && val2 == 2) {
                return "Stretch High"
            }
            return "Unknown (" + "${val1}" + " " + "${val2}" + ")"
        } catch (e: Exception) {
            return None
        }
    }

    public func getIntelligentExposureDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_INTELLIGENT_EXPOSURE, ["Off", "Low", "Standard", "High"])
    }

    public func getFlashWarningDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_FLASH_WARNING, ["No", "Yes (Flash required but disabled)"])
    }

    private static func trim(s: ?String): ?String {
        return if (s.isNone()) { 
                None 
            } else { 
                s.getOrThrow().trimAscii()
            }
    }

    public func getCountryDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_COUNTRY, Charsets.UTF8))
    }

    public func getStateDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_STATE, Charsets.UTF8))
    }

    public func getCityDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_CITY, Charsets.UTF8))
    }

    public func getLandmarkDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_LANDMARK, Charsets.UTF8))
    }

    public func getTitleDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_TITLE, Charsets.UTF8))
    }

    public func getBracketSettingsDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_BRACKET_SETTINGS, ["No Bracket", "3 Images, Sequence 0/-/+", "3 Images, Sequence -/0/+", "5 Images, Sequence 0/-/+ ", "5 Images, Sequence -/0/+", "7 Images, Sequence 0/-/+", "7 Images, Sequence -/0/+"])
    }

    public func getFlashCurtainDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_FLASH_CURTAIN, ["n/a", "1st", "2nd"])
    }

    public func getLongExposureNoiseReductionDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_LONG_EXPOSURE_NOISE_REDUCTION, 1, ["Off", "On"])
    }

    public func getLensFirmwareVersionDescription(): ?String {
        let bytes = _directory.getByteArray(PanasonicMakernoteDirectory.TAG_LENS_FIRMWARE_VERSION) ?? return None

        let sb = StringBuilder()
        for (i in 0..bytes.size) {
            sb.append(bytes[i])
            if (i < bytes.size - 1) {
                sb.append(".")
            }
        }
        return sb.toString()
    }

    public func getIntelligentDRangeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_INTELLIGENT_D_RANGE, ["Off", "Low", "Standard", "High"])
    }

    public func getClearRetouchDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_CLEAR_RETOUCH, ["Off", "On"])
    }

    public func getPhotoStyleDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_PHOTO_STYLE, ["Auto", "Standard or Custom", "Vivid", "Natural", "Monochrome", "Scenery", "Portrait"])
    }

    public func getShadingCompensationDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_SHADING_COMPENSATION, ["Off", "On"])
    }

    public func getAccelerometerZDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_ACCELEROMETER_Z) ?? return None
        return "${value}"
    }

    public func getAccelerometerXDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_ACCELEROMETER_X) ?? return None
        return "${value}"
    }

    public func getAccelerometerYDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_ACCELEROMETER_Y) ?? return None
        return "${value}"
    }

    public func getCameraOrientationDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_CAMERA_ORIENTATION, ["Normal", "Rotate CW", "Rotate 180", "Rotate CCW", "Tilt Upwards", "Tile Downwards"])
    }

    public func getRollAngleDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_ROLL_ANGLE) ?? return None
        return OtherUtil.decimalFormat(Float64(value) / 10.0, "0.#")
    }

    public func getPitchAngleDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_PITCH_ANGLE) ?? return None
        return OtherUtil.decimalFormat(Float64(value) / 10.0, "0.#")
    }

    public func getSweepPanoramaDirectionDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_SWEEP_PANORAMA_DIRECTION, ["Off", "Left to Right", "Right to Left", "Top to Bottom", "Bottom to Top"])
    }

    public func getTimerRecordingDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TIMER_RECORDING, ["Off", "Time Lapse", "Stop-motion Animation"])
    }

    public func getHDRDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_HDR) ?? return None
        match (value) {
            case 0 => return "Off"
            case 0x0064 => return "1 EV"
            case 0x00c8 => return "2 EV"
            case 0x012c => return "3 EV"
            case 0x8064 => return "1 EV (Auto)"
            case 0x80c8 => return "2 EV (Auto)"
            case 0x812c => return "3 EV (Auto)"
            case _ => return "Unknown (${value})"
        }
    }

    public func getShutterTypeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_SHUTTER_TYPE, ["Mechanical", "Electronic", "Hybrid"])
    }

    public func getTouchAeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_TOUCH_AE, ["Off", "On"])
    }

    public func getBabyNameDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_BABY_NAME, Charsets.UTF8))
    }

    public func getLocationDescription(): ?String {
        return trim(getStringFromBytes(PanasonicMakernoteDirectory.TAG_LOCATION, Charsets.UTF8))
    }

    public func getIntelligentResolutionDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_INTELLIGENT_RESOLUTION, ["Off", "null", "Auto", "On"])
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_CONTRAST, ["Normal"])
    }

    public func getWorldTimeLocationDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_WORLD_TIME_LOCATION, 1, ["Home", "Destination"])
    }

    public func getAdvancedSceneModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_ADVANCED_SCENE_MODE, 1, ["Normal", "Outdoor/Illuminations/Flower/HDR Art", "Indoor/Architecture/Objects/HDR B&W", "Creative", "Auto", "null", "Expressive", "Retro", "Pure", "Elegant", "null", "Monochrome", "Dynamic Art", "Silhouette"])
    }

    public func getUnknownDataDumpDescription(): ?String {
        return getByteLengthDescription(PanasonicMakernoteDirectory.TAG_UNKNOWN_DATA_DUMP)
    }

    public func getColorEffectDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_COLOR_EFFECT, 1, ["Off", "Warm", "Cool", "Black & White", "Sepia"])
    }

    public func getUptimeDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_UPTIME) ?? return None
        return "${Float64(value) / 100.0}" + " s"
    }

    public func getBurstModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_BURST_MODE, ["Off", "null", "On", "Indefinite", "Unlimited"])
    }

    public func getContrastModeDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_CONTRAST_MODE) ?? return None
        match (value) {
            case 0x0 => return "Normal"
            case 0x1 => return "Low"
            case 0x2 => return "High"
            case 0x6 => return "Medium Low"
            case 0x7 => return "Medium High"
            case 0x100 => return "Low"
            case 0x110 => return "Normal"
            case 0x120 => return "High"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getNoiseReductionDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_NOISE_REDUCTION, ["Standard (0)", "Low (-1)", "High (+1)", "Lowest (-2)", "Highest (+2)"])
    }

    public func getSelfTimerDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_SELF_TIMER, 1, ["Off", "10 s", "2 s"])
    }

    public func getRotationDescription(): ?String {
        let value = _directory.getInteger(PanasonicMakernoteDirectory.TAG_ROTATION) ?? return None
        match (value) {
            case 1 => return "Horizontal"
            case 3 => return "Rotate 180"
            case 6 => return "Rotate 90 CW"
            case 8 => return "Rotate 270 CW"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getAfAssistLampDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_AF_ASSIST_LAMP, 1, ["Fired", "Enabled but not used", "Disabled but required", "Disabled and not required"])
    }

    public func getColorModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_COLOR_MODE, ["Normal", "Natural", "Vivid"])
    }

    public func getOpticalZoomModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_OPTICAL_ZOOM_MODE, 1, ["Standard", "Extended"])
    }

    public func getConversionLensDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_CONVERSION_LENS, 1, ["Off", "Wide", "Telephoto", "Macro"])
    }

    public func getDetectedFacesDescription(): ?String {
        return buildFacesDescription((_directory as PanasonicMakernoteDirectory).getOrThrow().getDetectedFaces())
    }

    public func getRecognizedFacesDescription(): ?String {
        return buildFacesDescription((_directory as PanasonicMakernoteDirectory).getOrThrow().getRecognizedFaces())
    }

    private func buildFacesDescription(faces1: ?Array<Face>): ?String {
        if (faces1.isNone()) {
            return None
        }
        let faces = faces1.getOrThrow()
        let result = StringBuilder()
        for (i in 0..(faces.size)) {
            result.append("Face ")
            result.append(i + 1)
            result.append(": ")
            result.append(faces[i].toString())
            result.append("\n")
        }
        return if (result.size > 0) { 
                result.toString()
            } else { 
                None 
            }
    }

    private static let _sceneModes: Array<String> = ["Normal", "Portrait", "Scenery", "Sports", "Night Portrait", "Program", "Aperture Priority", "Shutter Priority", "Macro", "Spot", "Manual", "Movie Preview", "Panning", "Simple", "Color Effects", "Self Portrait", "Economy", "Fireworks", "Party", "Snow", "Night Scenery", "Food", "Baby", "Soft Skin", "Candlelight", "Starry Night", "High Sensitivity", "Panorama Assist", "Underwater", "Beach", "Aerial Photo", "Sunset", "Pet", "Intelligent ISO", "Clipboard", "High Speed Continuous Shooting", "Intelligent Auto", "null", "Multi-aspect", "null", "Transform", "Flash Burst", "Pin Hole", "Film Grain", "My Color", "Photo Frame", "null", "null", "null", "null", "HDR"]

    public func getRecordModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_RECORD_MODE, 1, _sceneModes)
    }

    public func getSceneModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_SCENE_MODE, 1, _sceneModes)
    }

    public func getFocusModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_FOCUS_MODE, 1, ["Auto", "Manual", "null", "Auto, Focus Button", "Auto, Continuous"])
    }

    public func getAfAreaModeDescription(): ?String {
        let values = _directory.getIntArray(PanasonicMakernoteDirectory.TAG_AF_AREA_MODE)
        if (values.isNone() || values.getOrThrow().size < 2) {
            return None
        }
        let value = values.getOrThrow()
        match (value[0]) {
            case 0 => match (value[1]) {
                case 1 => return "Spot Mode On"
                case 16 => return "Spot Mode Off"
                case _ => return "Unknown (" + "${value[0]}" + " " + "${value[1]}" + ")"
            }
            case 1 => match (value[1]) {
                case 0 => return "Spot Focusing"
                case 1 => return "5-area"
                case _ => return "Unknown (" + "${value[0]}" + " " + "${value[1]}" + ")"
            }
            case 16 => match (value[1]) {
                case 0 => return "1-area"
                case 16 => return "1-area (high speed)"
                case _ => return "Unknown (" + "${value[0]}" + " " + "${value[1]}" + ")"
            }
            case 32 => match (value[1]) {
                case 0 => return "Auto or Face Detect"
                case 1 => return "3-area (left)"
                case 2 => return "3-area (center)"
                case 3 => return "3-area (right)"
                case _ => return "Unknown (" + "${value[0]}" + " " + "${value[1]}" + ")"
            }
            case 64 => return "Face Detect"
            case _ => return "Unknown (" + "${value[0]}" + " " + "${value[1]}" + ")"
        }
    }

    public func getQualityModeDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_QUALITY_MODE, 2, ["High", "Normal", "null", "null", "Very High", "Raw", "null", "Motion Picture"])
    }

    public func getVersionDescription(): ?String {
        return getVersionBytesDescription(PanasonicMakernoteDirectory.TAG_FIRMWARE_VERSION, 2)
    }

    public func getMakernoteVersionDescription(): ?String {
        return getVersionBytesDescription(PanasonicMakernoteDirectory.TAG_MAKERNOTE_VERSION, 2)
    }

    public func getExifVersionDescription(): ?String {
        return getVersionBytesDescription(PanasonicMakernoteDirectory.TAG_EXIF_VERSION, 2)
    }

    public func getInternalSerialNumberDescription(): ?String {
        return get7BitStringFromBytes(PanasonicMakernoteDirectory.TAG_INTERNAL_SERIAL_NUMBER)
    }

    public func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(PanasonicMakernoteDirectory.TAG_WHITE_BALANCE, 1, ["Auto", "Daylight", "Cloudy", "Incandescent", "Manual", "null", "null", "Flash", "null", "Black & White", "Manual", "Shade"])
    }

    public func getBabyAgeDescription(): ?String {
        let age = (_directory as PanasonicMakernoteDirectory).getOrThrow().getAge(PanasonicMakernoteDirectory.TAG_BABY_AGE)
        return if (age.isNone()) { None } else { age.getOrThrow().toFriendlyString() }
    }

    public func getBabyAge1Description(): ?String {
        let age = (_directory as PanasonicMakernoteDirectory).getOrThrow().getAge(PanasonicMakernoteDirectory.TAG_BABY_AGE_1)
        return if (age.isNone()) { None } else { age.getOrThrow().toFriendlyString() }
    }
}
