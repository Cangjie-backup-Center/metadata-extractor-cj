/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class NikonType1MakernoteDirectory <: Directory {

    private static let _class_Name = "NikonType1MakernoteDirectory"

    public static let TAG_UNKNOWN_1: Int32 = 0x0002

    public static let TAG_QUALITY: Int32 = 0x0003

    public static let TAG_COLOR_MODE: Int32 = 0x0004

    public static let TAG_IMAGE_ADJUSTMENT: Int32 = 0x0005

    public static let TAG_CCD_SENSITIVITY: Int32 = 0x0006

    public static let TAG_WHITE_BALANCE: Int32 = 0x0007

    public static let TAG_FOCUS: Int32 = 0x0008

    public static let TAG_UNKNOWN_2: Int32 = 0x0009

    public static let TAG_DIGITAL_ZOOM: Int32 = 0x000A

    public static let TAG_CONVERTER: Int32 = 0x000B

    public static let TAG_UNKNOWN_3: Int32 = 0x0F00

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_CCD_SENSITIVITY, "CCD Sensitivity")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")
        _tagNameMap.add(TAG_DIGITAL_ZOOM, "Digital Zoom")
        _tagNameMap.add(TAG_CONVERTER, "Fisheye Converter")
        _tagNameMap.add(TAG_FOCUS, "Focus")
        _tagNameMap.add(TAG_IMAGE_ADJUSTMENT, "Image Adjustment")
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_UNKNOWN_1, "Makernote Unknown 1")
        _tagNameMap.add(TAG_UNKNOWN_2, "Makernote Unknown 2")
        _tagNameMap.add(TAG_UNKNOWN_3, "Makernote Unknown 3")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
    }

    public init() {
        super()
        this.setDescriptor(NikonType1MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Nikon Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
