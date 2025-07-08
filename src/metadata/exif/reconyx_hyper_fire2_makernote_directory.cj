/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxHyperFire2MakernoteDirectory <: Directory {

    private static let _class_Name = "ReconyxHyperFire2MakernoteDirectory"

    public static let TAG_FILE_NUMBER: Int32 = 16

    public static let TAG_DIRECTORY_NUMBER: Int32 = 18

    public static let TAG_FIRMWARE_VERSION: Int32 = 42

    public static let TAG_FIRMWARE_DATE: Int32 = 48

    public static let TAG_TRIGGER_MODE: Int32 = 52

    public static let TAG_SEQUENCE: Int32 = 54

    public static let TAG_EVENT_NUMBER: Int32 = 58

    public static let TAG_DATE_TIME_ORIGINAL: Int32 = 62

    public static let TAG_DAY_OF_WEEK: Int32 = 74

    public static let TAG_MOON_PHASE: Int32 = 76

    public static let TAG_AMBIENT_TEMPERATURE_FAHRENHEIT: Int32 = 78

    public static let TAG_AMBIENT_TEMPERATURE: Int32 = 80

    public static let TAG_CONTRAST: Int32 = 82

    public static let TAG_BRIGHTNESS: Int32 = 84

    public static let TAG_SHARPNESS: Int32 = 86

    public static let TAG_SATURATION: Int32 = 88

    public static let TAG_FLASH: Int32 = 90

    public static let TAG_AMBIENT_INFRARED: Int32 = 92

    public static let TAG_AMBIENT_LIGHT: Int32 = 94

    public static let TAG_MOTION_SENSITIVITY: Int32 = 96

    public static let TAG_BATTERY_VOLTAGE: Int32 = 98

    public static let TAG_BATTERY_VOLTAGE_AVG: Int32 = 100

    public static let TAG_BATTERY_TYPE: Int32 = 102

    public static let TAG_USER_LABEL: Int32 = 104

    public static let TAG_SERIAL_NUMBER: Int32 = 126

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_FILE_NUMBER, "File Number")
        _tagNameMap.add(TAG_DIRECTORY_NUMBER, "Directory Number")
        _tagNameMap.add(TAG_FIRMWARE_VERSION, "Firmware Version")
        _tagNameMap.add(TAG_FIRMWARE_DATE, "Firmware Date")
        _tagNameMap.add(TAG_TRIGGER_MODE, "Trigger Mode")
        _tagNameMap.add(TAG_SEQUENCE, "Sequence")
        _tagNameMap.add(TAG_EVENT_NUMBER, "Event Number")
        _tagNameMap.add(TAG_DATE_TIME_ORIGINAL, "Date/Time Original")
        _tagNameMap.add(TAG_DAY_OF_WEEK, "DaY of Week")
        _tagNameMap.add(TAG_MOON_PHASE, "Moon Phase")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE_FAHRENHEIT, "Ambient Temperature Fahrenheit")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE, "Ambient Temperature")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_BRIGHTNESS, "Brightness")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_FLASH, "Flash")
        _tagNameMap.add(TAG_AMBIENT_INFRARED, "Ambient Infrared")
        _tagNameMap.add(TAG_AMBIENT_LIGHT, "Ambient Light")
        _tagNameMap.add(TAG_MOTION_SENSITIVITY, "Motion Sensitivity")
        _tagNameMap.add(TAG_BATTERY_VOLTAGE, "Battery Voltage")
        _tagNameMap.add(TAG_BATTERY_VOLTAGE_AVG, "Battery Voltage Average")
        _tagNameMap.add(TAG_BATTERY_TYPE, "Battery Type")
        _tagNameMap.add(TAG_USER_LABEL, "User Label")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
    }

    public init() {
        super()
        this.setDescriptor(ReconyxHyperFire2MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Reconyx HyperFire 2 Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
