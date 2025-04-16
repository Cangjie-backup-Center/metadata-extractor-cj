/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.collection.*


public class Mp4VideoDirectory <: Mp4MediaDirectory {

    private static let _class_name:String = "Mp4VideoDirectory"

    public override func getClassName():String{
        return _class_name
    }

    public static let TAG_VENDOR:Int32 = 201

    public static let TAG_TEMPORAL_QUALITY:Int32  = 202

    public static let TAG_SPATIAL_QUALITY:Int32  = 203

    public static let TAG_WIDTH:Int32  = 204

    public static let TAG_HEIGHT:Int32  = 205

    public static let TAG_HORIZONTAL_RESOLUTION:Int32  = 206

    public static let TAG_VERTICAL_RESOLUTION:Int32  = 207

    public static let TAG_COMPRESSOR_NAME:Int32  = 208

    public static let TAG_DEPTH:Int32  = 209

    public static let TAG_COMPRESSION_TYPE:Int32  = 210

    public static let TAG_GRAPHICS_MODE:Int32  = 211

    public static let TAG_OPCOLOR:Int32  = 212

    public static let TAG_COLOR_TABLE:Int32  = 213

    public static let TAG_FRAME_RATE:Int32  = 214

    public init() {
        this.setDescriptor(Mp4VideoDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        Mp4MediaDirectory.addMp4MediaTags(_tagNameMap)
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
        return "MP4 Video"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
