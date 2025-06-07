/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusRawDevelopment2MakernoteDescriptor <: TagDescriptor<OlympusRawDevelopment2MakernoteDirectory> {
    
    private static let _class_Name = "OlympusRawDevelopment2MakernoteDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: OlympusRawDevelopment2MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 1075 => return getRawDevVersionDescription()
            case 1076 => return getRawDevExposureBiasValueDescription()
            case 1077 => return getRawDevColorSpaceDescription()
            case 1078 => return getRawDevNoiseReductionDescription()
            case 1079 => return getRawDevEngineDescription()
            case 1080 => return getRawDevPictureModeDescription()
            case 1081 => return getRawDevPmBwFilterDescription()
            case 1082 => return getRawDevPmPictureToneDescription()
            case 1083 => return getRawDevArtFilterDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getRawDevVersionDescription(): ?String {
        return getVersionBytesDescription(1075, 4)
    }

    public func getRawDevExposureBiasValueDescription(): ?String {
        return getIndexedDescription(1076, 1, ["Color Temperature", "Gray Point"])
    }

    public func getRawDevColorSpaceDescription(): ?String {
        return getIndexedDescription(1077, ["sRGB", "Adobe RGB", "Pro Photo RGB"])
    }

    public func getRawDevNoiseReductionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawDevelopment2MakernoteDirectory.TagRawDevNoiseReduction)){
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
            if (((v >> 3) & 1) != 0) {
                sb.append("Noise Filter (Auto), ")
            }
            if (sb.size > 2) {
                return String.join(sb.toString()[..sb.size - 2])
            }
            return sb.toString()
        }
        return None
    }

    public func getRawDevEngineDescription(): ?String {
        return getIndexedDescription(OlympusRawDevelopment2MakernoteDirectory.TagRawDevEngine, ["High Speed", "High Function", "Advanced High Speed", "Advanced High Function"])
    }

    public func getRawDevPictureModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(OlympusRawDevelopment2MakernoteDirectory.TagRawDevPictureMode)){
            match (value) {
                case 1 => return "Vivid"
                case 2 => return "Natural"
                case 3 => return "Muted"
                case 256 => return "Monotone"
                case 512 => return "Sepia"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getRawDevPmBwFilterDescription(): ?String {
        return getIndexedDescription(OlympusRawDevelopment2MakernoteDirectory.TagRawDevPmBwFilter, ["Neutral", "Yellow", "Orange", "Red", "Green"])
    }

    public func getRawDevPmPictureToneDescription(): ?String {
        return getIndexedDescription(OlympusRawDevelopment2MakernoteDirectory.TagRawDevPmPictureTone, ["Neutral", "Sepia", "Blue", "Purple", "Green"])
    }

    public func getRawDevArtFilterDescription(): ?String {
        return getFilterDescription(OlympusRawDevelopment2MakernoteDirectory.TagRawDevArtFilter)
    }

    public func getFilterDescription(tag: Int32): ?String {
        if(let Some(values) <- _directory.getIntArray(tag)){
            if (values.size == 0) {
                return None
            }
            let sb = StringBuilder()
            for (i in 0..Int64(values.size)) {
                if (i == 0) {
                    if(let Some(v) <- _filters.get(values[i])){
                        sb.append(v)
                    }else{
                        sb.append("[unknown]")
                    }
                } else {
                    sb.append("${values[i]}")
                    sb.append("; ")
                }
                sb.append("; ")
            }
            return String.fromUtf8(sb.toString().toArray()[..sb.size - 2])
        }
        return None
    }

    private static let _filters = HashMap<Int32, String>()

    static init(){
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
    }
}
