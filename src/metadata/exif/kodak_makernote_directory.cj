/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class KodakMakernoteDirectory <: Directory {

    private static let _class_Name = "KodakMakernoteDirectory"

    public static let TAG_KODAK_MODEL: Int32 = 0

    public static let TAG_QUALITY: Int32 = 9

    public static let TAG_BURST_MODE: Int32 = 10

    public static let TAG_IMAGE_WIDTH: Int32 = 12

    public static let TAG_IMAGE_HEIGHT: Int32 = 14

    public static let TAG_YEAR_CREATED: Int32 = 16

    public static let TAG_MONTH_DAY_CREATED: Int32 = 18

    public static let TAG_TIME_CREATED: Int32 = 20

    public static let TAG_BURST_MODE_2: Int32 = 24

    public static let TAG_SHUTTER_MODE: Int32 = 27

    public static let TAG_METERING_MODE: Int32 = 28

    public static let TAG_SEQUENCE_NUMBER: Int32 = 29

    public static let TAG_F_NUMBER: Int32 = 30

    public static let TAG_EXPOSURE_TIME: Int32 = 32

    public static let TAG_EXPOSURE_COMPENSATION: Int32 = 36

    public static let TAG_FOCUS_MODE: Int32 = 56

    public static let TAG_WHITE_BALANCE: Int32 = 64

    public static let TAG_FLASH_MODE: Int32 = 92

    public static let TAG_FLASH_FIRED: Int32 = 93

    public static let TAG_ISO_SETTING: Int32 = 94

    public static let TAG_ISO: Int32 = 96

    public static let TAG_TOTAL_ZOOM: Int32 = 98

    public static let TAG_DATE_TIME_STAMP: Int32 = 100

    public static let TAG_COLOR_MODE: Int32 = 102

    public static let TAG_DIGITAL_ZOOM: Int32 = 104

    public static let TAG_SHARPNESS: Int32 = 107

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_KODAK_MODEL, "Kodak Model")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_BURST_MODE, "Burst Mode")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_YEAR_CREATED, "Year Created")
        _tagNameMap.add(TAG_MONTH_DAY_CREATED, "Month/Day Created")
        _tagNameMap.add(TAG_TIME_CREATED, "Time Created")
        _tagNameMap.add(TAG_BURST_MODE_2, "Burst Mode 2")
        _tagNameMap.add(TAG_SHUTTER_MODE, "Shutter Speed")
        _tagNameMap.add(TAG_METERING_MODE, "Metering Mode")
        _tagNameMap.add(TAG_SEQUENCE_NUMBER, "Sequence Number")
        _tagNameMap.add(TAG_F_NUMBER, "F Number")
        _tagNameMap.add(TAG_EXPOSURE_TIME, "Exposure Time")
        _tagNameMap.add(TAG_EXPOSURE_COMPENSATION, "Exposure Compensation")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_FLASH_FIRED, "Flash Fired")
        _tagNameMap.add(TAG_ISO_SETTING, "ISO Setting")
        _tagNameMap.add(TAG_ISO, "ISO")
        _tagNameMap.add(TAG_TOTAL_ZOOM, "Total Zoom")
        _tagNameMap.add(TAG_DATE_TIME_STAMP, "Date/Time Stamp")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
    }

    public init() {
        super()
        this.setDescriptor(KodakMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Kodak Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
