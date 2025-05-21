/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CasioType1MakernoteDirectory <: Directory {

    private static let _class_Name = "CasioType1MakernoteDirectory"

    public static let TAG_RECORDING_MODE: Int32 = 0x0001

    public static let TAG_QUALITY: Int32 = 0x0002

    public static let TAG_FOCUSING_MODE: Int32 = 0x0003

    public static let TAG_FLASH_MODE: Int32 = 0x0004

    public static let TAG_FLASH_INTENSITY: Int32 = 0x0005

    public static let TAG_OBJECT_DISTANCE: Int32 = 0x0006

    public static let TAG_WHITE_BALANCE: Int32 = 0x0007

    public static let TAG_UNKNOWN_1: Int32 = 0x0008

    public static let TAG_UNKNOWN_2: Int32 = 0x0009

    public static let TAG_DIGITAL_ZOOM: Int32 = 0x000A

    public static let TAG_SHARPNESS: Int32 = 0x000B

    public static let TAG_CONTRAST: Int32 = 0x000C

    public static let TAG_SATURATION: Int32 = 0x000D

    public static let TAG_UNKNOWN_3: Int32 = 0x000E

    public static let TAG_UNKNOWN_4: Int32 = 0x000F

    public static let TAG_UNKNOWN_5: Int32 = 0x0010

    public static let TAG_UNKNOWN_6: Int32 = 0x0011

    public static let TAG_UNKNOWN_7: Int32 = 0x0012

    public static let TAG_UNKNOWN_8: Int32 = 0x0013

    public static let TAG_CCD_SENSITIVITY: Int32 = 0x0014

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_CCD_SENSITIVITY, "CCD Sensitivity")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_FLASH_INTENSITY, "Flash Intensity")
        _tagNameMap.add(TAG_FLASH_MODE, "Flash Mode")
        _tagNameMap.add(TAG_FOCUSING_MODE, "Focusing Mode")
        _tagNameMap.add(TAG_OBJECT_DISTANCE, "Object Distance")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_RECORDING_MODE, "Recording Mode")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_UNKNOWN_1, "Makernote Unknown 1")
        _tagNameMap.add(TAG_UNKNOWN_2, "Makernote Unknown 2")
        _tagNameMap.add(TAG_UNKNOWN_3, "Makernote Unknown 3")
        _tagNameMap.add(TAG_UNKNOWN_4, "Makernote Unknown 4")
        _tagNameMap.add(TAG_UNKNOWN_5, "Makernote Unknown 5")
        _tagNameMap.add(TAG_UNKNOWN_6, "Makernote Unknown 6")
        _tagNameMap.add(TAG_UNKNOWN_7, "Makernote Unknown 7")
        _tagNameMap.add(TAG_UNKNOWN_8, "Makernote Unknown 8")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
    }

    public init() {
        super()
        this.setDescriptor(CasioType1MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Casio Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
