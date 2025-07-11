/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class PentaxMakernoteDirectory <: Directory {

    private static let _class_Name = "PentaxMakernoteDirectory"

    public static let TAG_CAPTURE_MODE: Int32 = 0x0001

    public static let TAG_QUALITY_LEVEL: Int32 = 0x0002

    public static let TAG_FOCUS_MODE: Int32 = 0x0003

    public static let TAG_FLASH_MODE: Int32 = 0x0004

    public static let TAG_WHITE_BALANCE: Int32 = 0x0007

    public static let TAG_DIGITAL_ZOOM: Int32 = 0x000A

    public static let TAG_SHARPNESS: Int32 = 0x000B

    public static let TAG_CONTRAST: Int32 = 0x000C

    public static let TAG_SATURATION: Int32 = 0x000D

    public static let TAG_ISO_SPEED: Int32 = 0x0014

    public static let TAG_COLOUR: Int32 = 0x0017

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_TIME_ZONE: Int32 = 0x1000

    public static let TAG_DAYLIGHT_SAVINGS: Int32 = 0x1001

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_CAPTURE_MODE, "Capture Mode")
        _tagNameMap.add(TAG_QUALITY_LEVEL, "Quality Level")
        _tagNameMap.add(TAG_FOCUS_MODE, "Focus Mode")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_ISO_SPEED, "ISO Speed")
        _tagNameMap.add(TAG_COLOUR, "Colour")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_TIME_ZONE, "Time Zone")
        _tagNameMap.add(TAG_DAYLIGHT_SAVINGS, "Daylight Savings")
    }

    public init() {
        super()
        this.setDescriptor(PentaxMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Pentax Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
