/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawInfoMakernoteDescriptor <: TagDescriptor<OlympusRawInfoMakernoteDirectory> {
    
    private static let _class_Name = "OlympusRawInfoMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }

    public init(directory: OlympusRawInfoMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getVersionBytesDescription(99, 4)
            case 0x0200 => return getColorMatrix2Description()
            case 0x0601 => return getYCbCrCoefficientsDescription()
            case 0x1000 => return getOlympusLightSourceDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getColorMatrix2Description(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusRawInfoMakernoteDirectory.TagColorMatrix2)){
            let sb = StringBuilder()
            for (i in 0..values.size) {
                sb.append(Int16(values[i]))
                if (i < values.size - 1) {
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

    public func getYCbCrCoefficientsDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(OlympusRawInfoMakernoteDirectory.TagYCbCrCoefficients)){
            let ret = ArrayList<Rational>(values.size/2)
            for (i in 0..values.size/2) {
                ret.add(Rational(Int64(values[2 * i]), Int64(values[2 * i + 1])))
            }
            let sb = StringBuilder()
            for (i in 0..ret.size) {
                sb.append(ret[i].doubleValue().format(".1"))
                if (i < ret.size - 1) {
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

    public func getOlympusLightSourceDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawInfoMakernoteDirectory.TagLightSource)){
            match (Int16(value)) {
                case 0 => return "Unknown"
                case 16 => return "Shade"
                case 17 => return "Cloudy"
                case 18 => return "Fine Weather"
                case 20 => return "Tungsten (Incandescent)"
                case 22 => return "Evening Sunlight"
                case 33 => return "Daylight Fluorescent"
                case 34 => return "Day White Fluorescent"
                case 35 => return "Cool White Fluorescent"
                case 36 => return "White Fluorescent"
                case 256 => return "One Touch White Balance"
                case 512 => return "Custom 1-4"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }
}
