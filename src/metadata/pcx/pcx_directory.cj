/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.pcx


public class PcxDirectory <: Directory {

    private static let _class_Name = "PcxDirectory"

    public static let TAG_VERSION: Int32 = 1

    public static let TAG_BITS_PER_PIXEL: Int32 = 2

    public static let TAG_XMIN: Int32 = 3

    public static let TAG_YMIN: Int32 = 4

    public static let TAG_XMAX: Int32 = 5

    public static let TAG_YMAX: Int32 = 6

    public static let TAG_HORIZONTAL_DPI: Int32 = 7

    public static let TAG_VERTICAL_DPI: Int32 = 8

    public static let TAG_PALETTE: Int32 = 9

    public static let TAG_COLOR_PLANES: Int32 = 10

    public static let TAG_BYTES_PER_LINE: Int32 = 11

    public static let TAG_PALETTE_TYPE: Int32 = 12

    public static let TAG_HSCR_SIZE: Int32 = 13

    public static let TAG_VSCR_SIZE: Int32 = 14

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_VERSION, "Version")
        _tagNameMap.add(TAG_BITS_PER_PIXEL, "Bits Per Pixel")
        _tagNameMap.add(TAG_XMIN, "X Min")
        _tagNameMap.add(TAG_YMIN, "Y Min")
        _tagNameMap.add(TAG_XMAX, "X Max")
        _tagNameMap.add(TAG_YMAX, "Y Max")
        _tagNameMap.add(TAG_HORIZONTAL_DPI, "Horizontal DPI")
        _tagNameMap.add(TAG_VERTICAL_DPI, "Vertical DPI")
        _tagNameMap.add(TAG_PALETTE, "Palette")
        _tagNameMap.add(TAG_COLOR_PLANES, "Color Planes")
        _tagNameMap.add(TAG_BYTES_PER_LINE, "Bytes Per Line")
        _tagNameMap.add(TAG_PALETTE_TYPE, "Palette Type")
        _tagNameMap.add(TAG_HSCR_SIZE, "H Scr Size")
        _tagNameMap.add(TAG_VSCR_SIZE, "V Scr Size")
    }

    public init() {
        super()
        this.setDescriptor(PcxDescriptor(this))
    }

    public override func getName(): String {
        return "PCX"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
