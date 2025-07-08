/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ReconyxUltraFireMakernoteDirectory <: Directory {

    private static let _class_Name = "ReconyxUltraFireMakernoteDirectory"
    
    public static let MAKERNOTE_ID: Int32 = 0x00010000

    public static let MAKERNOTE_PUBLIC_ID: Int32 = 0x07f10001

    public static let TAG_LABEL: Int32 = 0

    public static let TAG_MAKERNOTE_ID: Int32 = 10

    public static let TAG_MAKERNOTE_SIZE: Int32 = 14

    public static let TAG_MAKERNOTE_PUBLIC_ID: Int32 = 18

    public static let TAG_MAKERNOTE_PUBLIC_SIZE: Int32 = 22

    public static let TAG_CAMERA_VERSION: Int32 = 24

    public static let TAG_UIB_VERSION: Int32 = 31

    public static let TAG_BTL_VERSION: Int32 = 38

    public static let TAG_PEX_VERSION: Int32 = 45

    public static let TAG_EVENT_TYPE: Int32 = 52

    public static let TAG_SEQUENCE: Int32 = 53

    public static let TAG_EVENT_NUMBER: Int32 = 55

    public static let TAG_DATE_TIME_ORIGINAL: Int32 = 59

    public static let TAG_DAY_OF_WEEK: Int32 = 66

    public static let TAG_MOON_PHASE: Int32 = 67

    public static let TAG_AMBIENT_TEMPERATURE_FAHRENHEIT: Int32 = 68

    public static let TAG_AMBIENT_TEMPERATURE: Int32 = 70

    public static let TAG_FLASH: Int32 = 72

    public static let TAG_BATTERY_VOLTAGE: Int32 = 73

    public static let TAG_SERIAL_NUMBER: Int32 = 75

    public static let TAG_USER_LABEL: Int32 = 80

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_LABEL, "Makernote Label")
        _tagNameMap.add(TAG_MAKERNOTE_ID, "Makernote ID")
        _tagNameMap.add(TAG_MAKERNOTE_SIZE, "Makernote Size")
        _tagNameMap.add(TAG_MAKERNOTE_PUBLIC_ID, "Makernote Public ID")
        _tagNameMap.add(TAG_MAKERNOTE_PUBLIC_SIZE, "Makernote Public Size")
        _tagNameMap.add(TAG_CAMERA_VERSION, "Camera Version")
        _tagNameMap.add(TAG_UIB_VERSION, "Uib Version")
        _tagNameMap.add(TAG_BTL_VERSION, "Btl Version")
        _tagNameMap.add(TAG_PEX_VERSION, "Pex Version")
        _tagNameMap.add(TAG_EVENT_TYPE, "Event Type")
        _tagNameMap.add(TAG_SEQUENCE, "Sequence")
        _tagNameMap.add(TAG_EVENT_NUMBER, "Event Number")
        _tagNameMap.add(TAG_DATE_TIME_ORIGINAL, "Date/Time Original")
        _tagNameMap.add(TAG_DAY_OF_WEEK, "Day of Week")
        _tagNameMap.add(TAG_MOON_PHASE, "Moon Phase")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE_FAHRENHEIT, "Ambient Temperature Fahrenheit")
        _tagNameMap.add(TAG_AMBIENT_TEMPERATURE, "Ambient Temperature")
        _tagNameMap.add(TAG_FLASH, "Flash")
        _tagNameMap.add(TAG_BATTERY_VOLTAGE, "Battery Voltage")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_USER_LABEL, "User Label")
    }

    public init() {
        super()
        this.setDescriptor(ReconyxUltraFireMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Reconyx UltraFire Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
