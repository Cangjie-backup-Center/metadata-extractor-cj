/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxHyperFireMakernoteDirectory <: Directory {

    private static let _class_Name = "ReconyxHyperFireMakernoteDirectory"

    public static let MAKERNOTE_VERSION: Int32 = 61697

    public static let TAG_MAKERNOTE_VERSION: Int32 = 0

    public static let TAG_FIRMWARE_VERSION: Int32 = 2

    public static let TAG_TRIGGER_MODE: Int32 = 12

    public static let TAG_SEQUENCE: Int32 = 14

    public static let TAG_EVENT_NUMBER: Int32 = 18

    public static let TAG_DATE_TIME_ORIGINAL: Int32 = 22

    public static let TAG_MOON_PHASE: Int32 = 36

    public static let TAG_AMBIENT_TEMPERATURE_FAHRENHEIT: Int32 = 38

    public static let TAG_AMBIENT_TEMPERATURE: Int32 = 40

    public static let TAG_SERIAL_NUMBER: Int32 = 42

    public static let TAG_CONTRAST: Int32 = 72

    public static let TAG_BRIGHTNESS: Int32 = 74

    public static let TAG_SHARPNESS: Int32 = 76

    public static let TAG_SATURATION: Int32 = 78

    public static let TAG_INFRARED_ILLUMINATOR: Int32 = 80

    public static let TAG_MOTION_SENSITIVITY: Int32 = 82

    public static let TAG_BATTERY_VOLTAGE: Int32 = 84

    public static let TAG_USER_LABEL: Int32 = 86

    private static let _tagNameMap = HashMap<Int32, String>()

    static func initialize() {
        _tagNameMap.add(TAG_MAKERNOTE_VERSION, "Makernote Version")
        _tagNameMap.add(TAG_FIRMWARE_VERSION, "Firmware Version")
        _tagNameMap.add(TAG_TRIGGER_MODE, "Trigger Mode")
        _tagNameMap.add(TAG_SEQUENCE, "Sequence")
        _tagNameMap.add(TAG_EVENT_NUMBER, "Event Number")
        _tagNameMap.add(TAG_DATE_TIME_ORIGINAL, "Date/Time Original")
        _tagNameMap.add(TAG_MOON_PHASE, "Moon Phase")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE_FAHRENHEIT, "Ambient Temperature Fahrenheit")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE, "Ambient Temperature")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_BRIGHTNESS, "Brightness")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_INFRARED_ILLUMINATOR, "Infrared Illuminator")
        _tagNameMap.add(TAG_MOTION_SENSITIVITY, "Motion Sensitivity")
        _tagNameMap.add(TAG_BATTERY_VOLTAGE, "Battery Voltage")
        _tagNameMap.add(TAG_USER_LABEL, "User Label")
    }

    public init() {
        super()
        this.setDescriptor(ReconyxHyperFireMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Reconyx HyperFire Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
