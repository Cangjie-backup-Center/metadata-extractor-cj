/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusImageProcessingMakernoteDescriptor <: TagDescriptor<OlympusImageProcessingMakernoteDirectory> {
    
    private static let _class_Name = "OlympusImageProcessingMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusImageProcessingMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getImageProcessingVersionDescription()
            case 0x0200 => return getColorMatrixDescription()
            case 0x1010 => return getNoiseReduction2Description()
            case 0x1011 => return getDistortionCorrection2Description()
            case 0x1012 => return getShadingCompensation2Description()
            case 0x101c => return getMultipleExposureModeDescription()
            case 0x1112 => return getAspectRatioDescription()
            case 0x1900 => return getKeystoneCompensationDescription()
            case 0x1901 => return getKeystoneDirectionDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getImageProcessingVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusImageProcessingMakernoteDirectory.TagImageProcessingVersion, 4)
    }

    public func getColorMatrixDescription(): ?String {
        if(let Some(obj) <- _directory.getIntArray(OlympusImageProcessingMakernoteDirectory.TagColorMatrix)){
            let sb = StringBuilder()
            for (i in 0..obj.size) {
                if (i != 0) {
                    sb.append(" ")
                }
                sb.append(Int16(obj[i]))
            }
            return sb.toString()
        }
        return None
    }

    public func getNoiseReduction2Description(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusImageProcessingMakernoteDirectory.TagNoiseReduction2)){
            if (value == 0) {
                return "(none)"
            }
            let sb = StringBuilder()
            let v = Int16(value)
            if ((v & 1) != 0) {
                sb.append("Noise Reduction, ")
            }
            if (((v >> 1) & 1) != 0) {
                sb.append("Noise Filter, ")
            }
            if (((v >> 2) & 1) != 0) {
                sb.append("Noise Filter (ISO Boost), ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    public func getDistortionCorrection2Description(): ?String {
        return getIndexedDescription(OlympusImageProcessingMakernoteDirectory.TagDistortionCorrection2, ["Off", "On"])
    }

    public func getShadingCompensation2Description(): ?String {
        return getIndexedDescription(OlympusImageProcessingMakernoteDirectory.TagShadingCompensation2, ["Off", "On"])
    }

    public func getMultipleExposureModeDescription(): ?String {
        var values:Array<Int32>
        if(let Some(v) <- _directory.getIntArray(OlympusImageProcessingMakernoteDirectory.TagMultipleExposureMode)){
            values = v
        }else{
            if(let Some(value) <- _directory.getInteger(OlympusImageProcessingMakernoteDirectory.TagMultipleExposureMode)){
                values = Array<Int32>(1) { _ => 0 }
                values[0] = value
            }
            return None
        }
        if (values.size == 0) {
            return None
        }
        let sb = StringBuilder()
        match (values[0]) {
            case 0 => sb.append("Off")
            case 2 => sb.append("On (2 frames)")
            case 3 => sb.append("On (3 frames)")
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

    public func getAspectRatioDescription(): ?String {
        if(let Some(values) <- _directory.getByteArray(OlympusImageProcessingMakernoteDirectory.TagAspectRatio)){
            if (values.size < 2) {
                return None
            }
            let join = "${values[0]} ${values[1]}"
            var ret: String = ""
            match(join){
                case "1 1" => ret = "4:3"
                case "1 4" => ret = "1:1"
                case "2 1" => ret = "3:2 (RAW)"
                case "2 2" => ret = "3:2"
                case "3 1" => ret = "16:9 (RAW)"
                case "3 3" => ret = "16:9"
                case "4 1" => ret = "1:1 (RAW)"
                case "4 4" => ret = "6:6"
                case "5 5" => ret = "5:4"
                case "6 6" => ret = "7:6"
                case "7 7" => ret = "6:5"
                case "8 8" => ret = "7:5"
                case "9 1" => ret = "3:4 (RAW)"
                case "9 9" => ret = "3:4"
                case _ => ret = "Unknown (${join})";
            }  
            return ret
        }
        return None
    }

    public func getKeystoneCompensationDescription(): ?String {
        if(let Some(values) <- _directory.getByteArray(OlympusImageProcessingMakernoteDirectory.TagKeystoneCompensation)){
            if (values.size < 2) {
                return None
            }
            let join = "${values[0]} ${values[1]}"
            var ret: String = ""
            match(join){
                case "0 0" => ret = "Off"
                case "0 1" => ret = "On"
                case _ => ret = "Unknown (${join})";
            }  
            return ret

        }
        return None
    }

    public func getKeystoneDirectionDescription(): ?String {
        return getIndexedDescription(OlympusImageProcessingMakernoteDirectory.TagKeystoneDirection, ["Vertical", "Horizontal"])
    }
}
