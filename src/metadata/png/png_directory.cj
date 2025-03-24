/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import std.collection.*

import metadata_extractor4cj.metadata.Directory

public class PngDirectory <: Directory {

    private static let _class_Name = "PngDirectory"

    public static let TAG_IMAGE_WIDTH: Int32 = 1
    public static let TAG_IMAGE_HEIGHT: Int32 = 2
    public static let TAG_BITS_PER_SAMPLE: Int32 = 3
    public static let TAG_COLOR_TYPE: Int32 = 4
    public static let TAG_COMPRESSION_TYPE: Int32 = 5
    public static let TAG_FILTER_METHOD: Int32 = 6
    public static let TAG_INTERLACE_METHOD: Int32 = 7
    public static let TAG_PALETTE_SIZE: Int32 = 8
    public static let TAG_PALETTE_HAS_TRANSPARENCY: Int32 = 9
    public static let TAG_SRGB_RENDERING_INTENT: Int32 = 10
    public static let TAG_GAMMA: Int32 = 11
    public static let TAG_ICC_PROFILE_NAME: Int32 = 12
    public static let TAG_TEXTUAL_DATA: Int32 = 13
    public static let TAG_LAST_MODIFICATION_TIME: Int32 = 14
    public static let TAG_BACKGROUND_COLOR: Int32 = 15

    public static let TAG_PIXELS_PER_UNIT_X: Int32 = 16
    public static let TAG_PIXELS_PER_UNIT_Y: Int32 = 17
    public static let TAG_UNIT_SPECIFIER: Int32 = 18

    public static let TAG_SIGNIFICANT_BITS: Int32 = 19

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>([
        (TAG_IMAGE_HEIGHT, "Image Height"),
        (TAG_IMAGE_WIDTH, "Image Width"),
        (TAG_BITS_PER_SAMPLE, "Bits Per Sample"),
        (TAG_COLOR_TYPE, "Color Type"),
        (TAG_COMPRESSION_TYPE, "Compression Type"),
        (TAG_FILTER_METHOD, "Filter Method"),
        (TAG_INTERLACE_METHOD, "Interlace Method"),
        (TAG_PALETTE_SIZE, "Palette Size"),
        (TAG_PALETTE_HAS_TRANSPARENCY, "Palette Has Transparency"),
        (TAG_SRGB_RENDERING_INTENT, "sRGB Rendering Intent"),
        (TAG_GAMMA, "Image Gamma"),
        (TAG_ICC_PROFILE_NAME, "ICC Profile Name"),
        (TAG_TEXTUAL_DATA, "Textual Data"),
        (TAG_LAST_MODIFICATION_TIME, "Last Modification Time"),
        (TAG_BACKGROUND_COLOR, "Background Color"),
        (TAG_PIXELS_PER_UNIT_X, "Pixels Per Unit X"),
        (TAG_PIXELS_PER_UNIT_Y, "Pixels Per Unit Y"),
        (TAG_UNIT_SPECIFIER, "Unit Specifier"),
        (TAG_SIGNIFICANT_BITS, "Significant Bits")
    ])


    private var _pngChunkType: PngChunkType

    public init(pngChunkType: PngChunkType) {
        super()
        _pngChunkType = pngChunkType
        this.setDescriptor(PngDescriptor(this))
    }

    public func getPngChunkType(): PngChunkType{
        return _pngChunkType
    }

    public override func getName(): String {
        return "PNG-" + _pngChunkType.getIdentifier()
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }


}
