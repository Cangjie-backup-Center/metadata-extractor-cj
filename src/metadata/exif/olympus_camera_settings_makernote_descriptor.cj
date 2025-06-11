/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusCameraSettingsMakernoteDescriptor <: TagDescriptor<OlympusCameraSettingsMakernoteDirectory> {

    private static let _class_Name = "OlympusCameraSettingsMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusCameraSettingsMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getCameraSettingsVersionDescription()
            case 0x0100 => return getPreviewImageValidDescription()
            case 0x0200 => return getExposureModeDescription()
            case 0x0201 => return getAeLockDescription()
            case 0x0202 => return getMeteringModeDescription()
            case 0x0203 => return getExposureShiftDescription()
            case 0x0204 => return getNdFilterDescription()
            case 0x0300 => return getMacroModeDescription()
            case 0x0301 => return getFocusModeDescription()
            case 0x0302 => return getFocusProcessDescription()
            case 0x0303 => return getAfSearchDescription()
            case 0x0304 => return getAfAreasDescription()
            case 0x0305 => return getAfPointSelectedDescription()
            case 0x0306 => return getAfFineTuneDescription()
            case 0x400 => return getFlashModeDescription()
            case 0x403 => return getFlashRemoteControlDescription()
            case 0x404 => return getFlashControlModeDescription()
            case 0x405 => return getFlashIntensityDescription()
            case 0x406 => return getManualFlashStrengthDescription()
            case 0x500 => return getWhiteBalance2Description()
            case 0x501 => return getWhiteBalanceTemperatureDescription()
            case 0x503 => return getCustomSaturationDescription()
            case 0x504 => return getModifiedSaturationDescription()
            case 0x505 => return getContrastSettingDescription()
            case 0x506 => return getSharpnessSettingDescription()
            case 0x507 => return getColorSpaceDescription()
            case 0x509 => return getSceneModeDescription()
            case 0x50a => return getNoiseReductionDescription()
            case 0x50b => return getDistortionCorrectionDescription()
            case 0x50c => return getShadingCompensationDescription()
            case 0x50f => return getGradationDescription()
            case 0x520 => return getPictureModeDescription()
            case 0x521 => return getPictureModeSaturationDescription()
            case 0x523 => return getPictureModeContrastDescription()
            case 0x524 => return getPictureModeSharpnessDescription()
            case 0x525 => return getPictureModeBWFilterDescription()
            case 0x526 => return getPictureModeToneDescription()
            case 0x527 => return getNoiseFilterDescription()
            case 0x529 => return getArtFilterDescription()
            case 0x52c => return getMagicFilterDescription()
            case 0x52d => return getPictureModeEffectDescription()
            case 0x52e => return getToneLevelDescription()
            case 0x52f => return getArtFilterEffectDescription()
            case 0x532 => return getColorCreatorEffectDescription()
            case 0x600 => return getDriveModeDescription()
            case 0x601 => return getPanoramaModeDescription()
            case 0x603 => return getImageQuality2Description()
            case 0x604 => return getImageStabilizationDescription()
            case 0x804 => return getStackedImageDescription()
            case 0x900 => return getManometerPressureDescription()
            case 0x901 => return getManometerReadingDescription()
            case 0x902 => return getExtendedWBDetectDescription()
            case 0x903 => return getRollAngleDescription()
            case 0x904 => return getPitchAngleDescription()
            case 0x908 => return getDateTimeUTCDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getCameraSettingsVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusCameraSettingsMakernoteDirectory.TagCameraSettingsVersion, 4)
    }

    public func getPreviewImageValidDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagPreviewImageValid, ["No", "Yes"])
    }

    public func getExposureModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagExposureMode, 1, ["Program", "Aperture-priority AE", "Shutter speed priority", "Program-shift"])
    }

    public func getAeLockDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagAeLock, ["Off", "On"])
    }

    public func getMeteringModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagMeteringMode)){
            match (value) {
                case 2 => return "Center-weighted average"
                case 3 => return "Spot"
                case 5 => return "ESP"
                case 261 => return "Pattern+AF"
                case 515 => return "Spot+Highlight control"
                case 1027 => return "Spot+Shadow control"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getExposureShiftDescription(): ?String {
        return getRationalOrDoubleString(OlympusCameraSettingsMakernoteDirectory.TagExposureShift)
    }

    public func getNdFilterDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagNdFilter, ["Off", "On"])
    }

    public func getMacroModeDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagMacroMode, ["Off", "On", "Super Macro"])
    }

    public func getFocusModeDescription(): ?String {
        var valuesOp = _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagFocusMode)
        if (valuesOp.isNone()) {
            if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagFocusMode)){
                valuesOp = [value]
            }else{
                return None
            } 
        }
        var values = valuesOp.getOrThrow()
        if (values.size == 0) {
            return None
        }
        let sb = StringBuilder()
        match (values[0]) {
            case 0 => sb.append("Single AF")
            case 1 => sb.append("Sequential shooting AF")
            case 2 => sb.append("Continuous AF")
            case 3 => sb.append("Multi AF")
            case 4 => sb.append("Face detect")
            case 10 => sb.append("MF")
            case _ => sb.append("Unknown (${values[0]})")
        }
        if (values.size > 1) {
            sb.append("; ")
            let value1 = values[1]
            if (value1 == 0) {
                sb.append("(none)")
            } else {
                if ((value1 & 1) > 0) {
                    sb.append("S-AF, ")
                }
                if (((value1 >> 2) & 1) > 0) {
                    sb.append("C-AF, ")
                }
                if (((value1 >> 4) & 1) > 0) {
                    sb.append("MF, ")
                }
                if (((value1 >> 5) & 1) > 0) {
                    sb.append("Face detect, ")
                }
                if (((value1 >> 6) & 1) > 0) {
                    sb.append("Imager AF, ")
                }
                if (((value1 >> 7) & 1) > 0) {
                    sb.append("Live View Magnification Frame, ")
                }
                if (((value1 >> 8) & 1) > 0) {
                    sb.append("AF sensor, ")
                }
                //todo
                //sb.setLength(Int64(Int64(sb.size) - 2))
            }
        }
        return sb.toString()
    }

    public func getFocusProcessDescription(): ?String {
        var values:Array<Int32>
        if(let Some(v) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagFocusProcess)){
            values = v
        }else{
            if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagFocusProcess)){
                values = [value]
            }else{
                return None
            }         
        }
        if (values.size == 0) {
            return None
        }
        let sb = StringBuilder()
        match (values[0]) {
            case 0 => sb.append("AF not used")
            case 1 => sb.append("AF used")
            case _ => sb.append("Unknown (${values[0]})")
        }
        if (Int64(values.size) > 1) {
            sb.append("; " + values[1].toString())
        }
        return sb.toString()
    }

    public func getAfSearchDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagAfSearch, ["Not Ready", "Ready"])
    }

    public func getAfAreasDescription(): ?String {
        let objOp = _directory.getObject(OlympusCameraSettingsMakernoteDirectory.TagAfAreas)
        if (objOp is Unit) {
            return None
        }
        if(let Some(obj) <- (objOp as Array<Int64>)){
            let sb = StringBuilder()
            for (point in obj) {
                if (point == 0) {
                    continue
                }
                if (sb.size == 0) {
                    sb.append("")
                }
                if (point == 0x36794285) {
                    sb.append("Left ")
                } else {
                    if (point == 0x79798585) {
                        sb.append("Center ")
                    } else {
                        if (point == 0xBD79C985) {
                            sb.append("Right ")
                        }
                    }
                }
                sb.append("(${(point >> 24) & 0xFF}/255,${(point >> 16) & 0xFF}/255)-(${(point >> 8) & 0xFF}/255,${point  & 0xFF}/255)")
            }
            if(sb.size == 0){
                return None
            }else{
                return sb.toString()
            }
        }
        return None
    }

    public func getAfPointSelectedDescription(): ?String {
        if(let Some(values) <- _directory.getRationalArray(OlympusCameraSettingsMakernoteDirectory.TagAfPointSelected)){
            if (values.size < 4) {
                return None
            }
            var index = 0
            if (values.size == 5 && values[0].longValue() == 0) {
                index = 1
            }
            let p1 = Int64(values[index].doubleValue() * 100.0)
            let p2 = Int64(values[index + 1].doubleValue() * 100.0)
            let p3 = Int64(values[index + 2].doubleValue() * 100.0)
            let p4 = Int64(values[index + 3].doubleValue() * 100.0)
            if (p1 + p2 + p3 + p4 == 0) {
                return "n/a"
            }
            return "(${p1}%%,${p2}%%) (${p3}%%,${p4}%%)"
        }
        return None
    }

    public func getAfFineTuneDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagAfFineTune, ["Off", "On"])
    }

    public func getFlashModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagFlashMode)){
            if (value == 0) {
                return "Off"
            }
            let sb = StringBuilder()
            let v = value
            if ((v & 1) != 0) {
                sb.append("On, ")
            }
            if (((v >> 1) & 1) != 0) {
                sb.append("Fill-in, ")
            }
            if (((v >> 2) & 1) != 0) {
                sb.append("Red-eye, ")
            }
            if (((v >> 3) & 1) != 0) {
                sb.append("Slow-sync, ")
            }
            if (((v >> 4) & 1) != 0) {
                sb.append("Forced On, ")
            }
            if (((v >> 5) & 1) != 0) {
                sb.append("2nd Curtain, ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getFlashRemoteControlDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagFlashRemoteControl)){
            match (value) {
                case 0 => return "Off"
                case 1 => return "Channel 1, Low"
                case 2 => return "Channel 2, Low"
                case 3 => return "Channel 3, Low"
                case 4 => return "Channel 4, Low"
                case 9 => return "Channel 1, Mid"
                case 10 => return "Channel 2, Mid"
                case 11 => return "Channel 3, Mid"
                case 12 => return "Channel 4, Mid"
                case 17 => return "Channel 1, High"
                case 18 => return "Channel 2, High"
                case 19 => return "Channel 3, High"
                case 20 => return "Channel 4, High"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getFlashControlModeDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagFlashControlMode)){
            if (values.size == 0) {
                return None
            }
            let sb = StringBuilder()
            match (values[0]) {
                case 0 => sb.append("Off")
                case 3 => sb.append("TTL")
                case 4 => sb.append("Auto")
                case 5 => sb.append("Manual")
                case _ => sb.append("Unknown (${values[0]})")
            }
            for (i in 1..values.size) {
                sb.append("; ${values[i]}")
            }
            return sb.toString()
        }
        return None
    }

    public func getFlashIntensityDescription(): ?String {
        if(let Some(values) <- _directory.getRationalArray(OlympusCameraSettingsMakernoteDirectory.TagFlashIntensity)){
            if (values.size == 0) {
                return None
            }
            if (values.size == 3) {
                if (values[0].getDenominator() == 0 && values[1].getDenominator() == 0 && values[2].getDenominator() == 0) {
                    return "n/a"
                }
            } else {
                if (values.size == 4) {
                    if (values[0].getDenominator() == 0 && values[1].getDenominator() == 0 && values[2].getDenominator() == 0 && values[3].getDenominator() == 0) {
                        return "n/a (x4)"
                    }
                }
            }
            let sb = StringBuilder()
            for (t in values) {
                sb.append(t.toString())
                sb.append(", ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getManualFlashStrengthDescription(): ?String {
        if(let Some(values) <- _directory.getRationalArray(OlympusCameraSettingsMakernoteDirectory.TagManualFlashStrength)){
            if (values.size == 0) {
                return None
            }
            if (Int64(values.size) == 3) {
                if (values[0].getDenominator() == 0 && values[1].getDenominator() == 0 && values[2].getDenominator() == 0) {
                    return "n/a"
                }
            } else {
                if (Int64(values.size) == 4) {
                    if (values[0].getDenominator() == 0 && values[1].getDenominator() == 0 && values[2].getDenominator() == 0 && values[3].getDenominator() == 0) {
                        return "n/a (x4)"
                    }
                }
            }
            let sb = StringBuilder()
            for (t in values) {
                sb.append(t.toString())
                sb.append(", ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return "n/a"
    }

    public func getWhiteBalance2Description(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagWhiteBalance2)){
            match (value) {
                case 0 => return "Auto"
                case 1 => return "Auto (Keep Warm Color Off)"
                case 16 => return "7500K (Fine Weather with Shade)"
                case 17 => return "6000K (Cloudy)"
                case 18 => return "5300K (Fine Weather)"
                case 20 => return "3000K (Tungsten light)"
                case 21 => return "3600K (Tungsten light-like)"
                case 22 => return "Auto Setup"
                case 23 => return "5500K (Flash)"
                case 33 => return "6600K (Daylight fluorescent)"
                case 34 => return "4500K (Neutral white fluorescent)"
                case 35 => return "4000K (Cool white fluorescent)"
                case 36 => return "White Fluorescent"
                case 48 => return "3600K (Tungsten light-like)"
                case 67 => return "Underwater"
                case 256 => return "One Touch WB 1"
                case 257 => return "One Touch WB 2"
                case 258 => return "One Touch WB 3"
                case 259 => return "One Touch WB 4"
                case 512 => return "Custom WB 1"
                case 513 => return "Custom WB 2"
                case 514 => return "Custom WB 3"
                case 515 => return "Custom WB 4"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getWhiteBalanceTemperatureDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagWhiteBalanceTemperature)){
            if (value == 0) {
                return "Auto"
            }
            return "${value}"
        }
        return None
    }

    public func getCustomSaturationDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagCustomSaturation)
    }

    public func getModifiedSaturationDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagModifiedSaturation, ["Off", "CM1 (Red Enhance)", "CM2 (Green Enhance)", "CM3 (Blue Enhance)", "CM4 (Skin Tones)"])
    }

    public func getContrastSettingDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagContrastSetting)
    }

    public func getSharpnessSettingDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagSharpnessSetting)
    }

    public func getColorSpaceDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagColorSpace, ["sRGB", "Adobe RGB", "Pro Photo RGB"])
    }

    public func getSceneModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagSceneMode)){
            match (value) {
                case 0 => return "Standard"
                case 6 => return "Auto"
                case 7 => return "Sport"
                case 8 => return "Portrait"
                case 9 => return "Landscape+Portrait"
                case 10 => return "Landscape"
                case 11 => return "Night Scene"
                case 12 => return "Self Portrait"
                case 13 => return "Panorama"
                case 14 => return "2 in 1"
                case 15 => return "Movie"
                case 16 => return "Landscape+Portrait"
                case 17 => return "Night+Portrait"
                case 18 => return "Indoor"
                case 19 => return "Fireworks"
                case 20 => return "Sunset"
                case 21 => return "Beauty Skin"
                case 22 => return "Macro"
                case 23 => return "Super Macro"
                case 24 => return "Food"
                case 25 => return "Documents"
                case 26 => return "Museum"
                case 27 => return "Shoot & Select"
                case 28 => return "Beach & Snow"
                case 29 => return "Self Portrait+Timer"
                case 30 => return "Candle"
                case 31 => return "Available Light"
                case 32 => return "Behind Glass"
                case 33 => return "My Mode"
                case 34 => return "Pet"
                case 35 => return "Underwater Wide1"
                case 36 => return "Underwater Macro"
                case 37 => return "Shoot & Select1"
                case 38 => return "Shoot & Select2"
                case 39 => return "High Key"
                case 40 => return "Digital Image Stabilization"
                case 41 => return "Auction"
                case 42 => return "Beach"
                case 43 => return "Snow"
                case 44 => return "Underwater Wide2"
                case 45 => return "Low Key"
                case 46 => return "Children"
                case 47 => return "Vivid"
                case 48 => return "Nature Macro"
                case 49 => return "Underwater Snapshot"
                case 50 => return "Shooting Guide"
                case 54 => return "Face Portrait"
                case 57 => return "Bulb"
                case 59 => return "Smile Shot"
                case 60 => return "Quick Shutter"
                case 63 => return "Slow Shutter"
                case 64 => return "Bird Watching"
                case 65 => return "Multiple Exposure"
                case 66 => return "e-Portrait"
                case 67 => return "Soft Background Shot"
                case 142 => return "Hand-held Starlight"
                case 154 => return "HDR"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }



    public func getNoiseReductionDescription(): ?String {
        if(let Some(v) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagNoiseReduction)){
            if(v == 0){
                return "(none)"
            }
            var sb = StringBuilder()
            if((v & 1) != 0){
                sb.append("Noise Reduction, ")
            }
            if(((v >> 1) & 1) != 0){
                sb.append("Noise Filter, ")
            }
            if(((v >> 2) & 1) != 0){
                sb.append("Noise Filter (ISO Boost), ")
            }
            if(((v >> 3) & 1) != 0){
                sb.append("Auto, ")
            }
            if(sb.size != 0){
                return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
            }else{
                return "(none)"
            }

        }
        return None

    }

    public func getDistortionCorrectionDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagDistortionCorrection, ["Off", "On"])
    }

    public func getShadingCompensationDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagShadingCompensation, ["Off", "On"])
    }

    public func getGradationDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagGradation)){
            if (values.size < 3) {
                return None
            }
            let join = "${values[0]} ${values[1]} ${values[2]}"
            var ret: String = ""
            match(join){
                case "0 0 0" => ret = "n/a"
                case "-1 -1 1" => ret = "Low Key"
                case "0 -1 1" => ret = "Normal"
                case "1 -1 1" => ret = "High Key"
                case _ => ret = "Unknown (${join})"
            }
            if (values.size > 3) {
                if (values[3] == 0) {
                    ret += "; User-Selected"
                } else {
                    if (values[3] == 1) {
                        ret += "; Auto-Override"
                    }
                }
            }
            return ret
        }
        return None
    }

    public func getPictureModeDescription(): ?String {
        var values:Array<Int32>
        if(let Some(v) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagPictureMode)){
            values = v
        }else{
            if (let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagNoiseReduction)){
                values = [value]
            }else{
                return None
            }
        }

        if (values.size == 0) {
            return None
        }
        let sb = StringBuilder()
        match (values[0]) {
            case 1 => sb.append("Vivid")
            case 2 => sb.append("Natural")
            case 3 => sb.append("Muted")
            case 4 => sb.append("Portrait")
            case 5 => sb.append("i-Enhance")
            case 256 => sb.append("Monotone")
            case 512 => sb.append("Sepia")
            case _ =>
                sb.append("Unknown (")
                sb.append(values[0])
                sb.append(")")
        }
        if (Int64(values.size) > 1) {
            sb.append("; ")
            sb.append(values[1])
        }
        return sb.toString()
    }

    public func getPictureModeSaturationDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagPictureModeSaturation)
    }

    public func getPictureModeContrastDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagPictureModeContrast)
    }

    public func getPictureModeSharpnessDescription(): ?String {
        return getValueMinMaxDescription(OlympusCameraSettingsMakernoteDirectory.TagPictureModeSharpness)
    }

    public func getPictureModeBWFilterDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagPictureModeBWFilter, ["n/a", "Neutral", "Yellow", "Orange", "Red", "Green"])
    }

    public func getPictureModeToneDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagPictureModeTone, ["n/a", "Neutral", "Sepia", "Blue", "Purple", "Green"])
    }

    public func getNoiseFilterDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagNoiseFilter)){
            let join = "${values[0]} ${values[1]} ${values[2]}"
            if (join == "0 0 0") {
                return "n/a"
            }
            if (join == "-2 -2 1") {
                return "Off"
            }
            if (join == "-1 -2 1") {
                return "Low"
            }
            if (join == "0 -2 1") {
                return "Standard"
            }
            if (join == "1 -2 1") {
                return "High"
            }
            return "Unknown (${join})"
        }
        return None
    }

    public func getArtFilterDescription(): ?String {
        return getFiltersDescription(OlympusCameraSettingsMakernoteDirectory.TagArtFilter)
    }

    public func getMagicFilterDescription(): ?String {
        return getFiltersDescription(OlympusCameraSettingsMakernoteDirectory.TagMagicFilter)
    }

    public func getPictureModeEffectDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagPictureModeEffect)){
            let key = "${values[0]} ${values[1]} ${values[2]}"
            if (key == "0 0 0") {
                return "n/a"
            }
            if (key == "-1 -1 1") {
                return "Low"
            }
            if (key == "0 -1 1") {
                return "Standard"
            }
            if (key == "1 -1 1") {
                return "High"
            }
            return "Unknown (${key})"
        }
        return None
    }

    public func getToneLevelDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagToneLevel)){
            if (values.size == 0) {
                return None
            }
            let sb = StringBuilder()
            for (i in 0..values.size) {
                if (i == 0 || i == 4 || i == 8 || i == 12 || i == 16 || i == 20 || i == 24) {
                    sb.append("${_toneLevelType.get(values[i])}; ")
                } else {
                    sb.append(values[i].toString())
                    sb.append("; ")
                }
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getArtFilterEffectDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagArtFilterEffect)){
            let sb = StringBuilder()
            for (i in 0..values.size) {
                if (i == 0) {
                    if(let Some(v) <- _filters.get(values[i])){
                        sb.append("${v}; ")
                    }else{
                        sb.append("[unknown]; ")
                    }
                } else {
                    if (i == 3) {
                        sb.append("Partial Color ")
                        sb.append(values[i].toString())
                        sb.append("; ")
                    } else {
                        if (i == 4) {
                            match (values[i]) {
                                case 0x8010 => sb.append("Star Light")
                                case 0x8020 => sb.append("Pin Hole")
                                case 0x8030 => sb.append("Frame")
                                case 0x8040 => sb.append("Soft Focus")
                                case 0x8050 => sb.append("White Edge")
                                case 0x8060 => sb.append("B&W")
                                case _ =>
                                    sb.append("Unknown (")
                                    sb.append(values[i].toString())
                                    sb.append(")")
                            }
                            sb.append("; ")
                        } else {
                            if (i == 6) {
                                match (values[i]) {
                                    case 0 => sb.append("No Color Filter")
                                    case 1 => sb.append("Yellow Color Filter")
                                    case 2 => sb.append("Orange Color Filter")
                                    case 3 => sb.append("Red Color Filter")
                                    case 4 => sb.append("Green Color Filter")
                                    case _ =>
                                        sb.append("Unknown (")
                                        sb.append(values[i].toString())
                                        sb.append(")")
                                }
                                sb.append("; ")
                            } else {
                                sb.append(values[i].toString())
                                sb.append("; ")
                            }
                        }
                    }
                }
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getColorCreatorEffectDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagColorCreatorEffect)){
            let sb = StringBuilder()
            for (i in 0..values.size) {
                if (i == 0) {
                    sb.append("Color ")
                    sb.append(values[i].toString())
                    sb.append("; ")
                } else {
                    if (i == 3) {
                        sb.append("Strength ")
                        sb.append(values[i].toString())
                        sb.append("; ")
                    } else {
                        sb.append(values[i].toString())
                        sb.append("; ")
                    }
                }
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getDriveModeDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagDriveMode)){
            if (values.size == 0 || values[0] == 0) {
                return "Single Shot"
            }
            let a = StringBuilder()
            if (values[0] == 5 && values.size >= 3) {
                let c = values[2]
                if ((c & 1) > 0) {
                    a.append("AE")
                }
                if (((c >> 1) & 1) > 0) {
                    a.append("WB")
                }
                if (((c >> 2) & 1) > 0) {
                    a.append("FL")
                }
                if (((c >> 3) & 1) > 0) {
                    a.append("MF")
                }
                if (((c >> 6) & 1) > 0) {
                    a.append("Focus")
                }
                a.append(" Bracketing")
            } else {
                match (values[0]) {
                    case 1 => a.append("Continuous Shooting")
                    case 2 => a.append("Exposure Bracketing")
                    case 3 => a.append("White Balance Bracketing")
                    case 4 => a.append("Exposure+WB Bracketing")
                    case _ =>
                        a.append("Unknown (")
                        a.append(values[0].toString())
                        a.append(")")
                }
            }
            a.append(", Shot ")
            a.append(values[1].toString())
            return a.toString()
        }
        return None
    }

    public func getPanoramaModeDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagPanoramaMode)){
            if (values.size == 0 || values[0] == 0) {
                return "Off"
            }
            let a: String
            match (values[0]) {
                case 1 => a = "Left to Right"
                case 2 => a = "Right to Left"
                case 3 => a = "Bottom to Top"
                case 4 => a = "Top to Bottom"
                case _ => a = "Unknown (" + values[0].toString() + ")"
            }
            return "${a}, Shot ${values[1]}"
        }
        return None
    }

    public func getImageQuality2Description(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagImageQuality2, 1, ["SQ", "HQ", "SHQ", "RAW", "SQ (5)"])
    }

    public func getImageStabilizationDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagImageStabilization, ["Off", "On, Mode 1", "On, Mode 2", "On, Mode 3", "On, Mode 4"])
    }

    public func getStackedImageDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagStackedImage)){
            if (values.size < 2) {
                return None
            }
            let v1 = values[0]
            let v2 = values[1]
            if (v1 == 0 && v2 == 0) {
                return "No"
            }
            if (v1 == 9 && v2 == 8) {
                return "Focus-stacked (8 images)"
            }
            return "Unknown (${v1} ${v2})"
        }
        return None
    }

    public func getManometerPressureDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusCameraSettingsMakernoteDirectory.TagManometerPressure)){
            return "${OtherUtil.decimalFormat(Float64(value / 10),"0.##")} kPa"
        }
        return None
    }

    public func getManometerReadingDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagManometerReading)){
            if (values.size < 2) {
                return None
            }
            return "${OtherUtil.decimalFormat(Float64(values[0]/ 10),"0.##")} m, ${OtherUtil.decimalFormat(Float64(values[1]/ 10),"0.##")} ft"
        }
        return None
    }

    public func getExtendedWBDetectDescription(): ?String {
        return getIndexedDescription(OlympusCameraSettingsMakernoteDirectory.TagExtendedWBDetect, ["Off", "On"])
    }

    public func getRollAngleDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagRollAngle)){
            if (values.size < 2) {
                return None
            }
            var ret: String = ""
            if (values[0] != 0) { 
                ret = "-${Float64(values[0]) / 10.0}"
            } else { 
                ret = "n/a" 
            }
            return "${ret} ${values[1]}"
        }
        return None
    }

    public func getPitchAngleDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusCameraSettingsMakernoteDirectory.TagPitchAngle)){
            if (values.size < 2) {
                return None
            }
            var ret: String = ""
            if (values[0] != 0) { 
                ret = "-${Float64(values[0]) / 10.0}"
            } else { 
                ret = "n/a" 
            }
            return "${ret} ${values[1]}"
        }
        return None
    }

    public func getDateTimeUTCDescription(): ?String {
        var value = _directory.getObject(OlympusCameraSettingsMakernoteDirectory.TagDateTimeUtc)
        if(value is Unit){
            return None            
        }
        return value as String  
    }

    private func getValueMinMaxDescription(tagId: Int32): ?String {
        if(let Some(values) <- _directory.getIntArray(tagId)){
            if (values.size < 3) {
                return None
            }
            return "${values[0]} (min ${values[1]}, max ${values[2]})"
        }
        return None
    }

    private func getFiltersDescription(tagId: Int32): ?String {
        if(let Some(values) <- _directory.getIntArray(tagId)){
            if (values.size == 0) {
                return None
            }
            let sb = StringBuilder()
            for (i in 0..values.size) {
                if (i == 0) {
                    if(let Some(v) <- _filters.get(values[i])){
                        sb.append(v)
                    }else{
                         sb.append("[unknown]")
                    }
                   
                } else {
                    sb.append(values[i].toString())
                }
                sb.append("; ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    private static let _toneLevelType = HashMap<Int32, String>()

    private static let _filters = HashMap<Int32, String>()

    static init() {
        _filters.add(0, "Off")
        _filters.add(1, "Soft Focus")
        _filters.add(2, "Pop Art")
        _filters.add(3, "Pale & Light Color")
        _filters.add(4, "Light Tone")
        _filters.add(5, "Pin Hole")
        _filters.add(6, "Grainy Film")
        _filters.add(9, "Diorama")
        _filters.add(10, "Cross Process")
        _filters.add(12, "Fish Eye")
        _filters.add(13, "Drawing")
        _filters.add(14, "Gentle Sepia")
        _filters.add(15, "Pale & Light Color II")
        _filters.add(16, "Pop Art II")
        _filters.add(17, "Pin Hole II")
        _filters.add(18, "Pin Hole III")
        _filters.add(19, "Grainy Film II")
        _filters.add(20, "Dramatic Tone")
        _filters.add(21, "Punk")
        _filters.add(22, "Soft Focus 2")
        _filters.add(23, "Sparkle")
        _filters.add(24, "Watercolor")
        _filters.add(25, "Key Line")
        _filters.add(26, "Key Line II")
        _filters.add(27, "Miniature")
        _filters.add(28, "Reflection")
        _filters.add(29, "Fragmented")
        _filters.add(31, "Cross Process II")
        _filters.add(32, "Dramatic Tone II")
        _filters.add(33, "Watercolor I")
        _filters.add(34, "Watercolor II")
        _filters.add(35, "Diorama II")
        _filters.add(36, "Vintage")
        _filters.add(37, "Vintage II")
        _filters.add(38, "Vintage III")
        _filters.add(39, "Partial Color")
        _filters.add(40, "Partial Color II")
        _filters.add(41, "Partial Color III")
        _toneLevelType.add(0, "0")
        _toneLevelType.add(-31999, "Highlights ")
        _toneLevelType.add(-31998, "Shadows ")
        _toneLevelType.add(-31997, "Midtones ")
    }
}