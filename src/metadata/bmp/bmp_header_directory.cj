/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.bmp


public class BmpHeaderDirectory <: Directory {

    private static let _class_Name = "BmpHeaderDirectory"

    public static let TAG_BITMAP_TYPE: Int32 = -2

    public static let TAG_HEADER_SIZE: Int32 = -1

    public static let TAG_IMAGE_HEIGHT: Int32 = 1

    public static let TAG_IMAGE_WIDTH: Int32 = 2

    public static let TAG_COLOUR_PLANES: Int32 = 3

    public static let TAG_BITS_PER_PIXEL: Int32 = 4

    public static let TAG_COMPRESSION: Int32 = 5

    public static let TAG_X_PIXELS_PER_METER: Int32 = 6

    public static let TAG_Y_PIXELS_PER_METER: Int32 = 7

    public static let TAG_PALETTE_COLOUR_COUNT: Int32 = 8

    public static let TAG_IMPORTANT_COLOUR_COUNT: Int32 = 9

    public static let TAG_RENDERING: Int32 = 10

    public static let TAG_COLOR_ENCODING: Int32 = 11

    public static let TAG_RED_MASK: Int32 = 12

    public static let TAG_GREEN_MASK: Int32 = 13

    public static let TAG_BLUE_MASK: Int32 = 14

    public static let TAG_ALPHA_MASK: Int32 = 15

    public static let TAG_COLOR_SPACE_TYPE: Int32 = 16

    public static let TAG_GAMMA_RED: Int32 = 17

    public static let TAG_GAMMA_GREEN: Int32 = 18

    public static let TAG_GAMMA_BLUE: Int32 = 19

    public static let TAG_INTENT: Int32 = 20

    public static let TAG_LINKED_PROFILE: Int32 = 21

    private static let _tagNameMap = HashMap<Int32, String>()

    static init (){
        _tagNameMap.add(TAG_BITMAP_TYPE, "Bitmap type")
        _tagNameMap.add(TAG_HEADER_SIZE, "Header Size")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_COLOUR_PLANES, "Planes")
        _tagNameMap.add(TAG_BITS_PER_PIXEL, "Bits Per Pixel")
        _tagNameMap.add(TAG_COMPRESSION, "Compression")
        _tagNameMap.add(TAG_X_PIXELS_PER_METER, "X Pixels per Meter")
        _tagNameMap.add(TAG_Y_PIXELS_PER_METER, "Y Pixels per Meter")
        _tagNameMap.add(TAG_PALETTE_COLOUR_COUNT, "Palette Colour Count")
        _tagNameMap.add(TAG_IMPORTANT_COLOUR_COUNT, "Important Colour Count")
        _tagNameMap.add(TAG_RENDERING, "Rendering")
        _tagNameMap.add(TAG_COLOR_ENCODING, "Color Encoding")
        _tagNameMap.add(TAG_RED_MASK, "Red Mask")
        _tagNameMap.add(TAG_GREEN_MASK, "Green Mask")
        _tagNameMap.add(TAG_BLUE_MASK, "Blue Mask")
        _tagNameMap.add(TAG_ALPHA_MASK, "Alpha Mask")
        _tagNameMap.add(TAG_COLOR_SPACE_TYPE, "Color Space Type")
        _tagNameMap.add(TAG_GAMMA_RED, "Red Gamma Curve")
        _tagNameMap.add(TAG_GAMMA_GREEN, "Green Gamma Curve")
        _tagNameMap.add(TAG_GAMMA_BLUE, "Blue Gamma Curve")
        _tagNameMap.add(TAG_INTENT, "Rendering Intent")
        _tagNameMap.add(TAG_LINKED_PROFILE, "Linked Profile File Name")
    }

    public init() {
        super()
        this.setDescriptor(BmpHeaderDescriptor(this))
    }

    public func getBitmapType(): ?BitmapType {
        if(let Some(value) <- getInteger(TAG_BITMAP_TYPE)){
            return BitmapType.typeOf(value)
        }
        return None     
    }

    public func getCompression(): ?Compression {
        return Compression.typeOf(this)

    }

    public func getRendering(): ?RenderingHalftoningAlgorithm {
        if(let Some(value) <- getInteger(TAG_RENDERING)){
            return RenderingHalftoningAlgorithm.typeOf(value)
        }
        return None   
    }

    public func getColorEncoding(): ?ColorEncoding {
        if(let Some(value) <- getInteger(TAG_COLOR_ENCODING)){
            return ColorEncoding.typeOf(value)
        }
        return None 
    }

    public func getColorSpaceType(): ?ColorSpaceType {
        if(let Some(value) <- getLongObject(TAG_COLOR_SPACE_TYPE)){
            return ColorSpaceType.typeOf(value)
        }
        return None 
    }

    public func getRenderingIntent(): ?RenderingIntent {
        if(let Some(value) <- getInteger(TAG_INTENT)){
            return RenderingIntent.typeOf(value)
        }
        return None
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getName(): String {
        return "BMP Header"
    }

    public override func getClassName():String {
        return _class_Name
    }
}


public class BitmapType {

    public static let BITMAP:BitmapType = BitmapType(0x4D42)

    public static let OS2_BITMAP_ARRAY:BitmapType = BitmapType(0x4142)

    public static let OS2_ICON:BitmapType = BitmapType(0x4349)

    public static let OS2_COLOR_ICON:BitmapType = BitmapType(0x4943)

    public static let OS2_COLOR_POINTER:BitmapType = BitmapType(0x5043)

    public static let OS2_POINTER:BitmapType = BitmapType(0x5450)

    public var value: Int32

    private BitmapType(value: Int32) {
        this.value = value
    }

    public func getValue(): Int32 {
        return this.value
    }

    public static func typeOf(_values: Int32): ?BitmapType {
        match (_values) {
            case 0x4D42 => return BitmapType.BITMAP
            case 0x4142 => return BitmapType.OS2_BITMAP_ARRAY
            case 0x4349 => return BitmapType.OS2_ICON
            case 0x4943 => return BitmapType.OS2_COLOR_ICON
            case 0x5043 => return BitmapType.OS2_COLOR_POINTER
            case 0x5450 => return BitmapType.OS2_POINTER
            //默认
            case _ => return BitmapType(-1)
        }
    }

    public func toString(): String {
        match (this.value) {
            case 0x4D42 => return "Standard"
            case 0x4142 => return "Bitmap Array"
            case 0x4349 => return "Monochrome Icon"
            case 0x4943 => return "Color Icon"
            case 0x5043 => return "Color Pointer"
            case 0x5450 => return "Monochrome Pointer"
            case _ => return "Unimplemented bitmap type "
        }
    }
}

public class Compression {
    public static let BI_RGB:Compression = Compression(0)

    public static let BI_RLE8:Compression = Compression(1)

    public static let BI_RLE4:Compression = Compression(2)

    public static let BI_BITFIELDS:Compression = Compression(3)

    public static let BI_HUFFMAN_1D:Compression = Compression(3)

    public static let BI_JPEG:Compression = Compression(4)

    public static let BI_RLE24:Compression = Compression(4)

    public static let BI_PNG:Compression = Compression(5)

    public static let BI_ALPHABITFIELDS:Compression = Compression(6)

    public static let BI_CMYK:Compression = Compression(11)

    public static let BI_CMYKRLE8:Compression = Compression(12)

    public static let BI_CMYKRLE4:Compression = Compression(13)

    private var value: Int32

    private init(value: Int32) {
        this.value = value
    }

    public func getValue(): Int32 {
        return value
    }

    public static func typeOf(directory: BmpHeaderDirectory): ?Compression {
        if(let Some(value) <- directory.getInteger(BmpHeaderDirectory.TAG_COMPRESSION) && let Some(headerSize) <- directory.getInteger(BmpHeaderDirectory.TAG_HEADER_SIZE)){
        if (headerSize == 0) {
            return Compression(-1)
        }
        return typeOf(value, headerSize)
        }
        return None
    }

    public static func typeOf(_values: Int32, headerSize: Int32): ?Compression {
        match (_values) {
            case 0 => return Compression.BI_RGB
            case 1 => return Compression.BI_RLE8
            case 2 => return Compression.BI_RLE4
            case 3 => 
                return if (headerSize == 64) { Compression.BI_HUFFMAN_1D } else { Compression.BI_BITFIELDS }
            case 4 => return if (headerSize == 64) { Compression.BI_RLE24 } else { Compression.BI_JPEG }
            case 5 => return Compression.BI_PNG
            case 6 => return Compression.BI_ALPHABITFIELDS
            case 11 => return Compression.BI_CMYK
            case 12 => return Compression.BI_CMYKRLE8
            case 13 => return Compression.BI_CMYKRLE4
            case _ => return Compression(-1)
        }
    }

    public func toString(): String {
        if (refEq(this,Compression.BI_RGB)) {
            return "None"
        } else if (refEq(this, Compression.BI_RLE8)) {
            return "RLE 8-bit/pixel"
        } else if (refEq(this, Compression.BI_RLE4)) {
            return "RLE 4-bit/pixel"
        } else if (refEq(this, Compression.BI_BITFIELDS)) {
            return "Bit Fields"
        } else if (refEq(this, Compression.BI_HUFFMAN_1D)) {
            return "Huffman 1D"
        } else if (refEq(this, Compression.BI_JPEG)) {
            return "JPEG"
        } else if (refEq(this, Compression.BI_RLE24)) {
            return "RLE 24-bit/pixel"
        } else if (refEq(this, Compression.BI_PNG)) {
            return "PNG"
        } else if (refEq(this, Compression.BI_ALPHABITFIELDS)) {
            return "RGBA Bit Fields"
        } else if (refEq(this, Compression.BI_CMYK)) {
            return "CMYK Uncompressed"
        } else if (refEq(this, Compression.BI_CMYKRLE8)) {
            return "CMYK RLE-8"
        } else if (refEq(this, Compression.BI_CMYKRLE4)) {
            return "CMYK RLE-4"
        } else {
            return "Unimplemented compression type "
        }
    }
}

public class RenderingHalftoningAlgorithm {
    public static let NONE:RenderingHalftoningAlgorithm = RenderingHalftoningAlgorithm(0)

    public static let ERROR_DIFFUSION:RenderingHalftoningAlgorithm = RenderingHalftoningAlgorithm(1)

    public static let PANDA:RenderingHalftoningAlgorithm = RenderingHalftoningAlgorithm(2)

    public static let SUPER_CIRCLE:RenderingHalftoningAlgorithm = RenderingHalftoningAlgorithm(3)

    public var value: Int32

    private init(value: Int32) {
        this.value = value
    }

    public func getValue(): Int32 {
        return value
    }

    public static func typeOf(_values: Int32): ?RenderingHalftoningAlgorithm {
        match (_values) {
            case 0 => return RenderingHalftoningAlgorithm.NONE
            case 1 => return RenderingHalftoningAlgorithm.ERROR_DIFFUSION
            case 2 => return RenderingHalftoningAlgorithm.PANDA
            case 3 => return RenderingHalftoningAlgorithm.SUPER_CIRCLE
            case _ => return RenderingHalftoningAlgorithm(-1)
        }
    }

    public func toString(): String {
        match (this.value) {
            case 0 => return "No Halftoning Algorithm"
            case 1 => return "Error Diffusion Halftoning"
            case 2 => return "Processing Algorithm for Noncoded Document Acquisition"
            case 3 => return "Super-circle Halftoning"
            case _ => return "Unimplemented rendering halftoning algorithm type "
        }
    }
}

public class ColorEncoding {
    public static let RGB:ColorEncoding = ColorEncoding(0)

    private var value: Int32

    private init(value: Int32) {
        this.value = value
    }

    public func getValue(): Int32 {
        return value
    }

    public static func typeOf(_values: Int32): ?ColorEncoding {
        return if (_values == 0) { ColorEncoding.RGB } else { ColorEncoding(-1) }
    }

    public func toString(): String {
        if (refEq(this,ColorEncoding.RGB)) {
            return "RGB"
        } else {
            return "Unimplemented color encoding type "
        }    
    }
}

public class ColorSpaceType{
    public static let LCS_CALIBRATED_RGB:ColorSpaceType = ColorSpaceType(0)

    public static let LCS_sRGB:ColorSpaceType = ColorSpaceType(0x73524742)

    public static let LCS_WINDOWS_COLOR_SPACE:ColorSpaceType = ColorSpaceType(0x57696E20)

    public static let PROFILE_LINKED:ColorSpaceType = ColorSpaceType(0x4C494E4B)

    public static let PROFILE_EMBEDDED:ColorSpaceType = ColorSpaceType(0x4D424544)

    private var value: Int64

    private init(value: Int64) {
        this.value = value
    }

    public func getValue(): Int64 {
        return value
    }

    public static func typeOf(_values: Int64): ?ColorSpaceType {
        match (_values) {
            case 0 => return ColorSpaceType.LCS_CALIBRATED_RGB
            case 0x73524742 => return ColorSpaceType.LCS_sRGB
            case 0x57696E20 => return ColorSpaceType.LCS_WINDOWS_COLOR_SPACE
            case 0x4C494E4B => return ColorSpaceType.PROFILE_LINKED
            case 0x4D424544 => return ColorSpaceType.PROFILE_EMBEDDED
            case _ => return ColorSpaceType(-1)
        }
    }

    public func toString(): String {
        if (refEq(this,ColorSpaceType.LCS_CALIBRATED_RGB)) {
            return "Calibrated RGB"
        } else if (refEq(this, ColorSpaceType.LCS_sRGB)) {
            return "sRGB Color Space"
        } else if (refEq(this, ColorSpaceType.LCS_WINDOWS_COLOR_SPACE)) {
            return "System Default Color Space, sRGB"
        } else if (refEq(this, ColorSpaceType.PROFILE_LINKED)) {
            return "Linked Profile"
        } else if (refEq(this, ColorSpaceType.PROFILE_EMBEDDED)) {
            return "Embedded Profile"
        } else {
            return "Unimplemented color space type "
        }    
    }
}

public class RenderingIntent {
    public static let LCS_GM_BUSINESS:RenderingIntent = RenderingIntent(1)

    public static let LCS_GM_GRAPHICS:RenderingIntent = RenderingIntent(2)

    public static let LCS_GM_IMAGES:RenderingIntent = RenderingIntent(4)

    public static let LCS_GM_ABS_COLORIMETRIC:RenderingIntent = RenderingIntent(8)

    private var value: Int32

    private init(value: Int32) {
        this.value = value
    }

    public func getValue(): Int32 {
        return value
    }

    public static func typeOf(_values: Int32): ?RenderingIntent {
        match (_values) {
            case 1 => return RenderingIntent.LCS_GM_BUSINESS
            case 2 => return RenderingIntent.LCS_GM_GRAPHICS
            case 4 => return RenderingIntent.LCS_GM_IMAGES
            case 8 => return RenderingIntent.LCS_GM_ABS_COLORIMETRIC
            case _ => return RenderingIntent(-1)
        }
    }

    public func toString(): String {
        if (refEq(this,RenderingIntent.LCS_GM_BUSINESS)) {
            return "Graphic, Saturation"
        } else if (refEq(this, RenderingIntent.LCS_GM_GRAPHICS)) {
            return "Proof, Relative Colorimetric"
        } else if (refEq(this, RenderingIntent.LCS_GM_IMAGES)) {
            return "Picture, Perceptual"
        } else if (refEq(this, RenderingIntent.LCS_GM_ABS_COLORIMETRIC)) {
            return "Match, Absolute Colorimetric"
        } else {
            return "Unimplemented rendering intent "
        }  
    }
}
