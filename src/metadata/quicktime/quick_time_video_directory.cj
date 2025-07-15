/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * @author Payton Garland
 */
public class QuickTimeVideoDirectory <: QuickTimeMediaDirectory {

    private static let _class_Name = "QuickTimeVideoDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_VENDOR : Int32 = 1

    public static let TAG_TEMPORAL_QUALITY : Int32  = 2

    public static let TAG_SPATIAL_QUALITY : Int32  = 3

    public static let TAG_WIDTH : Int32  = 4

    public static let TAG_HEIGHT : Int32  = 5

    public static let TAG_HORIZONTAL_RESOLUTION : Int32  = 6

    public static let TAG_VERTICAL_RESOLUTION : Int32  = 7

    public static let TAG_COMPRESSOR_NAME : Int32  = 8

    public static let TAG_DEPTH : Int32  = 9

    public static let TAG_COMPRESSION_TYPE : Int32  = 10

    public static let TAG_GRAPHICS_MODE : Int32  = 11

    public static let TAG_OPCOLOR : Int32  = 12

    public static let TAG_COLOR_TABLE : Int32  = 13

    public static let TAG_FRAME_RATE : Int32  = 14

    public init() {
        super()
        this.setDescriptor(QuickTimeVideoDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
        _tagNameMap.add(TAG_VENDOR, "Vendor")
        _tagNameMap.add(TAG_TEMPORAL_QUALITY, "Temporal Quality")
        _tagNameMap.add(TAG_SPATIAL_QUALITY, "Spatial Quality")
        _tagNameMap.add(TAG_WIDTH, "Width")
        _tagNameMap.add(TAG_HEIGHT, "Height")
        _tagNameMap.add(TAG_HORIZONTAL_RESOLUTION, "Horizontal Resolution")
        _tagNameMap.add(TAG_VERTICAL_RESOLUTION, "Vertical Resolution")
        _tagNameMap.add(TAG_COMPRESSOR_NAME, "Compressor Name")
        _tagNameMap.add(TAG_DEPTH, "Depth")
        _tagNameMap.add(TAG_COMPRESSION_TYPE, "Compression Type")
        _tagNameMap.add(TAG_GRAPHICS_MODE, "Graphics Mode")
        _tagNameMap.add(TAG_OPCOLOR, "Opcolor")
        _tagNameMap.add(TAG_COLOR_TABLE, "Color Table")
        _tagNameMap.add(TAG_FRAME_RATE, "Frame Rate")
    }

    public override func getName(): String {
        return "QuickTime Video"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
