/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxHyperFire2MakernoteDescriptor <: TagDescriptor<ReconyxHyperFire2MakernoteDirectory> {
    public init(directory: ReconyxHyperFire2MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 16 | 18 | 58 | 78 | 80 | 82 | 84 | 86 | 88 | 92 | 94 | 96 | 102 => 
                let src = _directory.getInteger(tagType) ?? return None
                return "${src}"
            case 42 | 52 | 104 => return _directory.getString(tagType)
            case 48 | 62 =>
                let date = _directory.getString(tagType) ?? return None
                try {
                    return DateTime.parse(date, DateTimeFormat.RFC3339).toString()
                } catch (e: Exception) {
                    return None
                }
            case 54 => 
                let sequence = _directory.getIntArray(tagType) ?? return None
                return "${sequence[0]}/${sequence[1]}"
            case 74 => return getIndexedDescription(tagType, ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"])
            case 76 => return getIndexedDescription(tagType, ["New", "Waxing Crescent", "First Quarter", "Waxing Gibbous", "Full", "Waning Gibbous", "Last Quarter", "Waning Crescent"])
            case 90 => return getIndexedDescription(tagType, ["Off", "On"]);
            case 98 | 100 =>
                let value = _directory.getDoubleObject(tagType) ?? return None
                return OtherUtil.decimalFormat(value,"0.###")
            case 126 =>
                let svalue = _directory.getStringValue(tagType) ?? return None
                return svalue.toString()
            case _ => return super.getDescription(tagType)
        }
    }
}
