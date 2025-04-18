/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import std.collection.*
import std.math.*
import metadata_extractor4cj.tools.*


public class Mp4Descriptor <: TagDescriptor<Mp4Directory> {
    public init(directory: Mp4Directory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): String {
        match (tagType) {
            case 1 => return getMajorBrandDescription()
            case 3 => return getCompatibleBrandsDescription()
            case 0x0104 => return getDurationDescription()
            case _ => return _directory.getString(tagType)
        }
    }

    private func getMajorBrandDescription(): String {
        let value:Array<UInt8> = _directory.getByteArray(Mp4Directory.TAG_MAJOR_BRAND)
        return Mp4Dictionary.lookup(Mp4Directory.TAG_MAJOR_BRAND, String.fromUtf8(value))
    }

    private func getCompatibleBrandsDescription(): String {
        let values:Array<String> = _directory.getStringArray(Mp4Directory.TAG_COMPATIBLE_BRANDS)
        let compatibleBrandsValues: ArrayList<String> = ArrayList<String>()
        for (value in values) {
            let compatibleBrandsValue:String = Mp4Dictionary.lookup(Mp4Directory.TAG_MAJOR_BRAND, value)
            compatibleBrandsValues.add(compatibleBrandsValue)
        }
        return compatibleBrandsValues.toArray().toString()
    }

    private func getDurationDescription(): String {
        let duration = _directory.getRational(Mp4Directory.TAG_DURATION_SECONDS)
        let value = duration.doubleValue()
        let hours: Int64 = Int64(value / (Float64(pow(60.0, 2))))
        let minutes: Int64 = Int64(value / (Float64(pow(60.0, 1))) - (Float64(hours) * 60.0))
        let seconds = Int64(ceil(value / (Float64(pow(60.0, 0))) - (Float64(minutes) * 60.0)))
        return "${OtherUtil.timeTo24Hour(hours)}:${OtherUtil.timeTo24Hour(minutes)}:${OtherUtil.timeTo24Hour(seconds)}"
    }
}
