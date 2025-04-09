/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifImageDirectory <: Directory {

    private static let _class_Name = "GifImageDirectory"

    public static let TAG_LEFT: Int32 = 1

    public static let TAG_TOP: Int32 = 2

    public static let TAG_WIDTH: Int32 = 3

    public static let TAG_HEIGHT: Int32 = 4

    public static let TAG_HAS_LOCAL_COLOUR_TABLE: Int32 = 5

    public static let TAG_IS_INTERLACED: Int32 = 6

    public static let TAG_IS_COLOR_TABLE_SORTED: Int32 = 7

    public static let TAG_LOCAL_COLOUR_TABLE_BITS_PER_PIXEL: Int32 = 8

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_LEFT, "Left")
        _tagNameMap.add(TAG_TOP, "Top")
        _tagNameMap.add(TAG_WIDTH, "Width")
        _tagNameMap.add(TAG_HEIGHT, "Height")
        _tagNameMap.add(TAG_HAS_LOCAL_COLOUR_TABLE, "Has Local Colour Table")
        _tagNameMap.add(TAG_IS_INTERLACED, "Is Interlaced")
        _tagNameMap.add(TAG_IS_COLOR_TABLE_SORTED, "Is Local Colour Table Sorted")
        _tagNameMap.add(TAG_LOCAL_COLOUR_TABLE_BITS_PER_PIXEL, "Local Colour Table Bits Per Pixel")
    }

    public init() {
        super()
        this.setDescriptor(GifImageDescriptor(this))
    }

    public override func getName(): String {
        return "GIF Image"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
