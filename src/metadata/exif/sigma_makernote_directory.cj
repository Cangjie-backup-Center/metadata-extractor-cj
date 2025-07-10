/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SigmaMakernoteDirectory <: Directory {

    private static let _class_Name = "SigmaMakernoteDirectory"

    public static let TAG_SERIAL_NUMBER: Int32 = 0x2

    public static let TAG_DRIVE_MODE: Int32 = 0x3

    public static let TAG_RESOLUTION_MODE: Int32 = 0x4

    public static let TAG_AUTO_FOCUS_MODE: Int32 = 0x5

    public static let TAG_FOCUS_SETTING: Int32 = 0x6

    public static let TAG_WHITE_BALANCE: Int32 = 0x7

    public static let TAG_EXPOSURE_MODE: Int32 = 0x8

    public static let TAG_METERING_MODE: Int32 = 0x9

    public static let TAG_LENS_RANGE: Int32 = 0xa

    public static let TAG_COLOR_SPACE: Int32 = 0xb

    public static let TAG_EXPOSURE: Int32 = 0xc

    public static let TAG_CONTRAST: Int32 = 0xd

    public static let TAG_SHADOW: Int32 = 0xe

    public static let TAG_HIGHLIGHT: Int32 = 0xf

    public static let TAG_SATURATION: Int32 = 0x10

    public static let TAG_SHARPNESS: Int32 = 0x11

    public static let TAG_FILL_LIGHT: Int32 = 0x12

    public static let TAG_COLOR_ADJUSTMENT: Int32 = 0x14

    public static let TAG_ADJUSTMENT_MODE: Int32 = 0x15

    public static let TAG_QUALITY: Int32 = 0x16

    public static let TAG_FIRMWARE: Int32 = 0x17

    public static let TAG_SOFTWARE: Int32 = 0x18

    public static let TAG_AUTO_BRACKET: Int32 = 0x19

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_DRIVE_MODE, "Drive Mode")
        _tagNameMap.add(TAG_RESOLUTION_MODE, "Resolution Mode")
        _tagNameMap.add(TAG_AUTO_FOCUS_MODE, "Auto Focus Mode")
        _tagNameMap.add(TAG_FOCUS_SETTING, "Focus Setting")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_EXPOSURE_MODE, "Exposure Mode")
        _tagNameMap.add(TAG_METERING_MODE, "Metering Mode")
        _tagNameMap.add(TAG_LENS_RANGE, "Lens Range")
        _tagNameMap.add(TAG_COLOR_SPACE, "Color Space")
        _tagNameMap.add(TAG_EXPOSURE, "Exposure")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_SHADOW, "Shadow")
        _tagNameMap.add(TAG_HIGHLIGHT, "Highlight")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_FILL_LIGHT, "Fill Light")
        _tagNameMap.add(TAG_COLOR_ADJUSTMENT, "Color Adjustment")
        _tagNameMap.add(TAG_ADJUSTMENT_MODE, "Adjustment Mode")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_FIRMWARE, "Firmware")
        _tagNameMap.add(TAG_SOFTWARE, "Software")
        _tagNameMap.add(TAG_AUTO_BRACKET, "Auto Bracket")
    }

    public init() {
        super()
        this.setDescriptor(SigmaMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Sigma Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
