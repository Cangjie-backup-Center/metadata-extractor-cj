/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * @author Payton Garland
 */
public open class QuickTimeDescriptor <: TagDescriptor<QuickTimeDirectory> {
    public init(directory: QuickTimeDirectory) {
        super(directory)
    }

    public open func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x1000 => return getMajorBrandDescription()
            case 0x1002 => return getCompatibleBrandsDescription()
            case 0x0104 => return getDurationDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getMajorBrandDescription(): ?String {
        if(let Some(value) <- _directory.getByteArray(QuickTimeDirectory.TAG_MAJOR_BRAND)){
            return QuickTimeDictionary.lookup(QuickTimeDirectory.TAG_MAJOR_BRAND, String.fromUtf8(value))
        }
        return None
    }

    private func getCompatibleBrandsDescription(): ?String {
        if(let Some(values) <- _directory.getStringArray(QuickTimeDirectory.TAG_COMPATIBLE_BRANDS)){
            let compatibleBrandsValues = ArrayList<String>()
            for (value in values) {
                if(let Some(compatibleBrandsValue) <- QuickTimeDictionary.lookup(QuickTimeDirectory.TAG_MAJOR_BRAND, value)){
                    compatibleBrandsValues.add(compatibleBrandsValue)
                }else{
                    compatibleBrandsValues.add(value)
                }
            }
            return compatibleBrandsValues.toArray().toString()
        }
        return None

    }

    private func getDurationDescription(): ?String {
        if(let Some(duration) <- _directory.getRational(QuickTimeDirectory.TAG_DURATION_SECONDS)){
            let value = duration.doubleValue()
            let hours: Int32 = Int32(value / (Float64(pow(60.0, 2))))
            let minutes: Int32 = Int32(value / (Float64(pow(60.0, 1))) - (Float64(hours) * 60.0))
            let seconds = Int32(ceil(value / (Float64(pow(60.0, 0))) - (Float64(minutes) * 60.0)))
            return "${OtherUtil.decimalFormatInt32(hours,2)}:${OtherUtil.decimalFormatInt32(minutes,2)}:${OtherUtil.decimalFormatInt32(seconds,2)}"
        }
        return None
    }
}
