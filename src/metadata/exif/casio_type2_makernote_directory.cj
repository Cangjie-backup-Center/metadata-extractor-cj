/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CasioType2MakernoteDirectory <: Directory {

    private static let _class_Name = "CasioType2MakernoteDirectory"

    public static let TAG_THUMBNAIL_DIMENSIONS: Int32 = 0x0002

    public static let TAG_THUMBNAIL_SIZE: Int32 = 0x0003

    public static let TAG_THUMBNAIL_OFFSET: Int32 = 0x0004

    public static let TAG_QUALITY_MODE: Int32 = 0x0008

    public static let TAG_IMAGE_SIZE: Int32 = 0x0009

    public static let TAG_FOCUS_MODE_1: Int32 = 0x000D

    public static let TAG_ISO_SENSITIVITY: Int32 = 0x0014

    public static let TAG_WHITE_BALANCE_1: Int32 = 0x0019

    public static let TAG_FOCAL_LENGTH: Int32 = 0x001D

    public static let TAG_SATURATION: Int32 = 0x001F

    public static let TAG_CONTRAST: Int32 = 0x0020

    public static let TAG_SHARPNESS: Int32 = 0x0021

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_PREVIEW_THUMBNAIL: Int32 = 0x2000

    public static let TAG_WHITE_BALANCE_BIAS: Int32 = 0x2011

    public static let TAG_WHITE_BALANCE_2: Int32 = 0x2012

    public static let TAG_OBJECT_DISTANCE: Int32 = 0x2022

    public static let TAG_FLASH_DISTANCE: Int32 = 0x2034

    public static let TAG_RECORD_MODE: Int32 = 0x3000

    public static let TAG_SELF_TIMER: Int32 = 0x3001

    public static let TAG_QUALITY: Int32 = 0x3002

    public static let TAG_FOCUS_MODE_2: Int32 = 0x3003

    public static let TAG_TIME_ZONE: Int32 = 0x3006

    public static let TAG_BESTSHOT_MODE: Int32 = 0x3007

    public static let TAG_CCD_ISO_SENSITIVITY: Int32 = 0x3014

    public static let TAG_COLOUR_MODE: Int32 = 0x3015

    public static let TAG_ENHANCEMENT: Int32 = 0x3016

    public static let TAG_FILTER: Int32 = 0x3017

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_THUMBNAIL_DIMENSIONS, "Thumbnail Dimensions")
        _tagNameMap.add(TAG_THUMBNAIL_SIZE, "Thumbnail Size")
        _tagNameMap.add(TAG_THUMBNAIL_OFFSET, "Thumbnail Offset")
        _tagNameMap.add(TAG_QUALITY_MODE, "Quality Mode")
        _tagNameMap.add(TAG_IMAGE_SIZE, "Image Size")
        _tagNameMap.add(TAG_FOCUS_MODE_1, "Focus Mode")
        _tagNameMap.add(TAG_ISO_SENSITIVITY, "ISO Sensitivity")
        _tagNameMap.add(TAG_WHITE_BALANCE_1, "White Balance")
        _tagNameMap.add(TAG_FOCAL_LENGTH, "Focal Length")
        _tagNameMap.add(TAG_SATURATION, "Saturation")
        _tagNameMap.add(TAG_CONTRAST, "Contrast")
        _tagNameMap.add(TAG_SHARPNESS, "Sharpness")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_PREVIEW_THUMBNAIL, "Casio Preview Thumbnail")
        _tagNameMap.add(TAG_WHITE_BALANCE_BIAS, "White Balance Bias")
        _tagNameMap.add(TAG_WHITE_BALANCE_2, "White Balance")
        _tagNameMap.add(TAG_OBJECT_DISTANCE, "Object Distance")
        _tagNameMap.add(TAG_FLASH_DISTANCE, "Flash Distance")
        _tagNameMap.add(TAG_RECORD_MODE, "Record Mode")
        _tagNameMap.add(TAG_SELF_TIMER, "Self Timer")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_FOCUS_MODE_2, "Focus Mode")
        _tagNameMap.add(TAG_TIME_ZONE, "Time Zone")
        _tagNameMap.add(TAG_BESTSHOT_MODE, "BestShot Mode")
        _tagNameMap.add(TAG_CCD_ISO_SENSITIVITY, "CCD ISO Sensitivity")
        _tagNameMap.add(TAG_COLOUR_MODE, "Colour Mode")
        _tagNameMap.add(TAG_ENHANCEMENT, "Enhancement")
        _tagNameMap.add(TAG_FILTER, "Filter")
    }

    public init() {
        super()
        this.setDescriptor(CasioType2MakernoteDescriptor(this))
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
