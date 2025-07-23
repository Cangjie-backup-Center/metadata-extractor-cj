/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxHyperFireMakernoteDescriptor <: TagDescriptor<ReconyxHyperFireMakernoteDirectory> {
    
    public init(directory: ReconyxHyperFireMakernoteDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0 | 18 | 82 | 38 | 40 | 72 | 74 | 76 | 78 => 
                let src = _directory.getInteger(tagType) ?? return None
                return "${src}"
            case 2 | 12 | 86 => return _directory.getString(tagType)
            case 14 => 
                if(let Some(sequence) <- _directory.getIntArray(tagType)){
                    return "${sequence[0]}/${sequence[1]}"
                }
                return None
            case 84 => 
                if(let Some(value) <- _directory.getDoubleObject(tagType)){
                    return OtherUtil.decimalFormatMath(value,"0.###")
                }
                return None                
            case 22 =>
                let date = _directory.getString(tagType) ?? return None
                try {
                    return DateTime.parse(date, DateTimeFormat.RFC3339).toString()
                } catch (e: Exception) {
                    return None
                }
            case 36 => return getIndexedDescription(tagType, ["New", "Waxing Crescent", "First Quarter", "Waxing Gibbous", "Full", "Waning Gibbous", "Last Quarter", "Waning Crescent"])
            case 42 =>
                let svalue = _directory.getStringValue(tagType) ?? return None
                return svalue.toString()
            case 80 => return getIndexedDescription(tagType, ["Off", "On"])
            case _ => return super.getDescription(tagType)
        }
    }
}
