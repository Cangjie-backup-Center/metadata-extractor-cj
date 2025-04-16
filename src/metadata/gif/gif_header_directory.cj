/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifHeaderDirectory <: Directory {

    private static let _class_Name = "GifHeaderDirectory"

    public static let TAG_GIF_FORMAT_VERSION: Int32 = 1

    public static let TAG_IMAGE_WIDTH: Int32 = 2

    public static let TAG_IMAGE_HEIGHT: Int32 = 3

    public static let TAG_COLOR_TABLE_SIZE: Int32 = 4

    public static let TAG_IS_COLOR_TABLE_SORTED: Int32 = 5

    public static let TAG_BITS_PER_PIXEL: Int32 = 6

    public static let TAG_HAS_GLOBAL_COLOR_TABLE: Int32 = 7

    public static let TAG_TRANSPARENT_COLOR_INDEX: Int32 = 8

    public static let TAG_BACKGROUND_COLOR_INDEX: Int32 = 8

    public static let TAG_PIXEL_ASPECT_RATIO: Int32 = 9

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_GIF_FORMAT_VERSION, "GIF Format Version")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_COLOR_TABLE_SIZE, "Color Table Size")
        _tagNameMap.add(TAG_IS_COLOR_TABLE_SORTED, "Is Color Table Sorted")
        _tagNameMap.add(TAG_BITS_PER_PIXEL, "Bits per Pixel")
        _tagNameMap.add(TAG_HAS_GLOBAL_COLOR_TABLE, "Has Global Color Table")
        _tagNameMap.add(TAG_BACKGROUND_COLOR_INDEX, "Background Color Index")
        _tagNameMap.add(TAG_PIXEL_ASPECT_RATIO, "Pixel Aspect Ratio")
    }

    public init() {
        super()
        this.setDescriptor(GifHeaderDescriptor(this))
    }

    public override func getName(): String {
        return "GIF Header"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
