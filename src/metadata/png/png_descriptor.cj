/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import std.collection.*

import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.KeyValuePair
import metadata_extractor4cj.lang.SequentialReader
import metadata_extractor4cj.lang.SequentialByteArrayReader

public class PngDescriptor<: TagDescriptor<PngDirectory> {

    public init(directory: PngDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): String {
        match (tagType) {
            case 4 =>
                return getColorTypeDescription()
            case 5 =>
                return getCompressionTypeDescription()
            case 6 =>
                return getFilterMethodDescription()
            case 7 =>
                return getInterlaceMethodDescription()
            case 9 =>
                return getPaletteHasTransparencyDescription()
            case 10 =>
                return getIsSrgbColorSpaceDescription()
            case 13 =>
                return getTextualDataDescription()
            case 15 =>
                return getBackgroundColorDescription()
            case 18 =>
                return getUnitSpecifierDescription()
            case _ =>
                return super.getDescription(Int32(tagType))
        }
    }

    public func getColorTypeDescription(): String{
        var value: Int32 = _directory.getInteger(PngDirectory.TAG_COLOR_TYPE)
        if (value == 0){
            return ""
        }
        var colorType = PngColorType.fromNumericValue(value)
        return colorType.getDescription()
    }

    public func getCompressionTypeDescription(): String{
        return getIndexedDescription(PngDirectory.TAG_COMPRESSION_TYPE, "Deflate")
    }

    public func getFilterMethodDescription(): String{
        return getIndexedDescription(PngDirectory.TAG_FILTER_METHOD, "Adaptive")
    }

    public func getInterlaceMethodDescription(): String{
        return getIndexedDescription(PngDirectory.TAG_INTERLACE_METHOD, "No Interlace", "Adam7 Interlace")
    }

    public func getPaletteHasTransparencyDescription(): String{
        return getIndexedDescription(PngDirectory.TAG_PALETTE_HAS_TRANSPARENCY, "", "Yes")
    }

    public func getIsSrgbColorSpaceDescription(): String{
        return getIndexedDescription(
            PngDirectory.TAG_SRGB_RENDERING_INTENT,
            "Perceptual",
            "Relative Colorimetric",
            "Saturation",
            "Absolute Colorimetric"
        )
    }

    public func getUnitSpecifierDescription(): String{
        return getIndexedDescription(
            PngDirectory.TAG_UNIT_SPECIFIER,
            "Unspecified",
            "Metres"
        )
    }

    public func getTextualDataDescription(): String{
        var object = _directory.getObject(PngDirectory.TAG_TEXTUAL_DATA)
        if (object.isNone()) {
            return ""
        }
        var keyValues: ArrayList<KeyValuePair> = (object.getOrThrow() as ArrayList<KeyValuePair>).getOrThrow()
        var sb: StringBuilder = StringBuilder()
        for (keyValue in keyValues) {
            if (sb.size != 0) {
                sb.append('\n')
            }
            sb.append("${keyValue.getKey()}: ${keyValue.getValue().toString()}")
        }
        return sb.toString()
    }

    public func getBackgroundColorDescription(): String{
        var bytes: Array<Byte> = _directory.getByteArray(PngDirectory.TAG_BACKGROUND_COLOR)
        if (bytes.isEmpty()) {
            return ""
        }
        var reader: SequentialReader = SequentialByteArrayReader(bytes)
        try {
            match (bytes.size) {
                case 1 =>
                    return "Palette Index ${reader.getUInt8()}"
                case 2 =>
                    return "Greyscale Level ${reader.getUInt16()}"
                case 6 =>
                    return "R ${reader.getUInt16()}, G ${reader.getUInt16()}, B ${reader.getUInt16()}"
                case _ => return ""
            }
        } catch (e: Exception) {
            return ""
        }
        return ""
    }


}