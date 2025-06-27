/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawDevelopmentMakernoteDescriptor <: TagDescriptor<OlympusRawDevelopmentMakernoteDirectory> {
    
    private static let _class_Name = "OlympusRawDevelopmentMakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusRawDevelopmentMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getRawDevVersionDescription()
            case 0x0108 => return getRawDevColorSpaceDescription()
            case 0x0109 => return getRawDevEngineDescription()
            case 0x010a => return getRawDevNoiseReductionDescription()
            case 0x010b => return getRawDevEditStatusDescription()
            case 0x010c => return getRawDevSettingsDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getRawDevVersionDescription(): ?String {
        return getVersionBytesDescription(OlympusRawDevelopmentMakernoteDirectory.TagRawDevVersion, 4)
    }

    public func getRawDevColorSpaceDescription(): ?String {
        return getIndexedDescription(OlympusRawDevelopmentMakernoteDirectory.TagRawDevColorSpace, ["sRGB", "Adobe RGB", "Pro Photo RGB"])
    }

    public func getRawDevEngineDescription(): ?String {
        return getIndexedDescription(OlympusRawDevelopmentMakernoteDirectory.TagRawDevEngine, ["High Speed", "High Function", "Advanced High Speed", "Advanced High Function"])
    }

    public func getRawDevNoiseReductionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawDevelopmentMakernoteDirectory.TagRawDevNoiseReduction)){
            if (value == 0) {
                return "(none)"
            }
            let sb = StringBuilder()
            let v = value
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

    public func getRawDevEditStatusDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawDevelopmentMakernoteDirectory.TagRawDevEditStatus)){
            match (value) {
                case 0 => return "Original"
                case 1 => return "Edited (Landscape)"
                case 6 | 8 => return "Edited (Portrait)"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getRawDevSettingsDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawDevelopmentMakernoteDirectory.TagRawDevSettings)){
            if (value == 0) {
                return "(none)"
            }
            let sb = StringBuilder()
            let v = value
            if ((v & 1) != 0) {
                sb.append("WB Color Temp, ")
            }
            if (((v >> 1) & 1) != 0) {
                sb.append("WB Gray Point, ")
            }
            if (((v >> 2) & 1) != 0) {
                sb.append("Saturation, ")
            }
            if (((v >> 3) & 1) != 0) {
                sb.append("Contrast, ")
            }
            if (((v >> 4) & 1) != 0) {
                sb.append("Sharpness, ")
            }
            if (((v >> 5) & 1) != 0) {
                sb.append("Color Space, ")
            }
            if (((v >> 6) & 1) != 0) {
                sb.append("High Function, ")
            }
            if (((v >> 7) & 1) != 0) {
                sb.append("Noise Reduction, ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }
}
