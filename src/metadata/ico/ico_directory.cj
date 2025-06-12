/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.ico

public class IcoDirectory <: Directory {

    private static let _class_Name = "IcoDirectory"

    public static let TAG_IMAGE_TYPE: Int32 = 1

    public static let TAG_IMAGE_WIDTH: Int32 = 2

    public static let TAG_IMAGE_HEIGHT: Int32 = 3

    public static let TAG_COLOUR_PALETTE_SIZE: Int32 = 4

    public static let TAG_COLOUR_PLANES: Int32 = 5

    public static let TAG_CURSOR_HOTSPOT_X: Int32 = 6

    public static let TAG_BITS_PER_PIXEL: Int32 = 7

    public static let TAG_CURSOR_HOTSPOT_Y: Int32 = 8

    public static let TAG_IMAGE_SIZE_BYTES: Int32 = 9

    public static let TAG_IMAGE_OFFSET_BYTES: Int32 = 10

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_IMAGE_TYPE, "Image Type")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_COLOUR_PALETTE_SIZE, "Colour Palette Size")
        _tagNameMap.add(TAG_COLOUR_PLANES, "Colour Planes")
        _tagNameMap.add(TAG_CURSOR_HOTSPOT_X, "Hotspot X")
        _tagNameMap.add(TAG_BITS_PER_PIXEL, "Bits Per Pixel")
        _tagNameMap.add(TAG_CURSOR_HOTSPOT_Y, "Hotspot Y")
        _tagNameMap.add(TAG_IMAGE_SIZE_BYTES, "Image Size Bytes")
        _tagNameMap.add(TAG_IMAGE_OFFSET_BYTES, "Image Offset Bytes")
    }

    public init() {
        super()
        this.setDescriptor(IcoDescriptor(this))
    }

    public override func getName(): String {
        return "ICO"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
