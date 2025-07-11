/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class LeicaMakernoteDescriptor <: TagDescriptor<LeicaMakernoteDirectory> {

    public init(directory: LeicaMakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0300 => return getQualityDescription()
            case 0x0302 => return getUserProfileDescription()
            case 0x0304 => return getWhiteBalanceDescription()
            case 0x0311 => return getExternalSensorBrightnessValueDescription()
            case 0x0312 => return getMeasuredLvDescription()
            case 0x0313 => return getApproximateFNumberDescription()
            case 0x0320 => return getCameraTemperatureDescription()
            case 0x0322 | 0x0324 | 0x0323 => return getSimpleRational(tagType)
            case _ => return super.getDescription(tagType)
        }
    }

    private func getCameraTemperatureDescription(): ?String {
        return getFormattedInt(LeicaMakernoteDirectory.TAG_CAMERA_TEMPERATURE, " C")
    }

    private func getApproximateFNumberDescription(): ?String {
        return getSimpleRational(LeicaMakernoteDirectory.TAG_APPROXIMATE_F_NUMBER)
    }

    private func getMeasuredLvDescription(): ?String {
        return getSimpleRational(LeicaMakernoteDirectory.TAG_MEASURED_LV)
    }

    private func getExternalSensorBrightnessValueDescription(): ?String {
        return getSimpleRational(LeicaMakernoteDirectory.TAG_EXTERNAL_SENSOR_BRIGHTNESS_VALUE)
    }

    private func getWhiteBalanceDescription(): ?String {
        return getIndexedDescription(LeicaMakernoteDirectory.TAG_WHITE_BALANCE, ["Auto or Manual", "Daylight", "Fluorescent", "Tungsten", "Flash", "Cloudy", "Shadow"])
    }

    private func getUserProfileDescription(): ?String {
        return getIndexedDescription(LeicaMakernoteDirectory.TAG_QUALITY, 1, ["User Profile 1", "User Profile 2", "User Profile 3", "User Profile 0 (Dynamic)"])
    }

    private func getQualityDescription(): ?String {
        return getIndexedDescription(LeicaMakernoteDirectory.TAG_QUALITY, 1, ["Fine", "Basic"])
    }
}
