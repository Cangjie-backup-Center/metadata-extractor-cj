/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxUltraFireMakernoteDescriptor <: TagDescriptor<ReconyxUltraFireMakernoteDirectory> {
    public init(directory: ReconyxUltraFireMakernoteDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 10 | 18 => 
                if(let Some(sc) <- _directory.getInteger(tagType)){
                    return OtherUtil.hexadecimalFormat(sc,8)
                }
                return None
            case 0 | 24 | 31 | 38 | 45 | 52 | 80 => 
                return _directory.getString(tagType)
            case 53 => let sequence = _directory.getIntArray(tagType) ?? return None
                return "${sequence[0]}/${sequence[1]}"
            case 59 =>
                let date = _directory.getString(tagType) ?? return None
                try {
                    return DateTime.parse(date, DateTimeFormat.RFC3339).toString()
                } catch (e: Exception) {
                    return None
                }
            case 67 => return getIndexedDescription(tagType, ["New", "Waxing Crescent", "First Quarter", "Waxing Gibbous", "Full", "Waning Gibbous", "Last Quarter", "Waning Crescent"])
            case 14 | 22 | 55 | 68 | 70 =>
                let src = _directory.getInteger(tagType) ?? return None
                return "${src}"
            case 72 => return getIndexedDescription(tagType, ["Off", "On"]);
            case 73 =>
                let value = _directory.getDoubleObject(tagType) ?? return None
                return OtherUtil.decimalFormat(value,"0.###")
            case 75 => 
                let svalue = _directory.getStringValue(tagType) ?? return None
                return svalue.toString();
            case _ => return super.getDescription(tagType)
        }
    }
}
