/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusFocusInfoMakernoteDescriptor <: TagDescriptor<OlympusFocusInfoMakernoteDirectory> {
    
    private static let _class_Name = "OlympusFocusInfoMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusFocusInfoMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getFocusInfoVersionDescription()
            case 0x0209 => return getAutoFocusDescription()
            case 0x0305 => return getFocusDistanceDescription()
            case 0x0308 => return getAfPointDescription()
            case 0x1201 => return getExternalFlashDescription()
            case 0x1204 => return getExternalFlashBounceDescription()
            case 0x1205 => return getExternalFlashZoomDescription()
            case 0x1209 => return getManualFlashDescription()
            case 0x120A => return getMacroLedDescription()
            case 0x1500 => return getSensorTemperatureDescription()
            case 0x1600 => return getImageStabilizationDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getFocusInfoVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusFocusInfoMakernoteDirectory.TagFocusInfoVersion, 4)
    }

    public func getAutoFocusDescription(): ?String {
        return getIndexedDescription(OlympusFocusInfoMakernoteDirectory.TagAutoFocus, ["Off", "On"])
    }

    public func getFocusDistanceDescription(): ?String {
        if(let Some(value) <- _directory.getRational(OlympusFocusInfoMakernoteDirectory.TagFocusDistance)){
            if (value.getNumerator() == -1 || value.getNumerator() == 0) {
                return "inf"
            }
            return "${Float64(value.getNumerator()) / 1000.0} m"
        }
        return "inf"
    }

    public func getAfPointDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusFocusInfoMakernoteDirectory.TagAfPoint)){
            return "${value}"
        }
        return None
    }

    public func getExternalFlashDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusFocusInfoMakernoteDirectory.TagExternalFlash)){
            if (values.size < 2) {
                return None
            }
            let join = "${values[0]} ${values[1]}"
            var ret: String = ""
            match(join){
                case "0 0" => ret = "Off"
                case "1 0" => ret = "On"
                case _ => ret = "Unknown (${join})";
            }  
            return ret

        }
        return None
    }

    public func getExternalFlashBounceDescription(): ?String {
        return getIndexedDescription(OlympusFocusInfoMakernoteDirectory.TagExternalFlashBounce, ["Bounce or Off", "Direct"])
    }

    public func getExternalFlashZoomDescription(): ?String {
        var values:Array<Int32>
        if(let Some(v) <- _directory.getIntArray(OlympusFocusInfoMakernoteDirectory.TagExternalFlashZoom)){
            values = v
        }else{
            if(let Some(value) <- _directory.getInteger(OlympusFocusInfoMakernoteDirectory.TagExternalFlashZoom)){
                values = Array<Int32>(1) { _ => 0 }
                values[0] = value
            }
            return None
        }
        if (values.size == 0) {
            return None
        }

        var join = "${values[0]}"
        if (values.size > 1) {
            join = "${values[0]} ${values[1]}"
        }
        match(join){
            case "0" => return "Off"
            case "1" => return "On"
            case "0 0" => return "Off"
            case "1 0" => return "On"
            case _ => return "Unknown (${join})"
        }
    }

    public func getManualFlashDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusFocusInfoMakernoteDirectory.TagManualFlash)){
            if(values.size == 0){
                return None
            }
            if (values[0] == 0) {
                return "Off"
            }
            if(values.size < 1){
                return None
            }
            if (values[1] == 1) {
                return "Full"
            }
            return "On (1/${values[1]} strength)"
            }
        return None
    }

    public func getMacroLedDescription(): ?String {
        return getIndexedDescription(OlympusFocusInfoMakernoteDirectory.TagMacroLed, ["Off", "On"])
    }

    public func getSensorTemperatureDescription(): ?String {
        return _directory.getString(OlympusFocusInfoMakernoteDirectory.TagSensorTemperature)
    }

    public func getImageStabilizationDescription(): ?String {
        if(let Some(values) <- _directory.getByteArray(OlympusFocusInfoMakernoteDirectory.TagImageStabilization)){
            if (Int64(values[0] | values[1] | values[2] | values[3]) == 0) {
                return "Off"
            }
            if((values[43] & 1) > 0){
                return "On, Mode 1"
            }else{
                return "On, Mode 2"
            }
        }
        return None
    }
}
