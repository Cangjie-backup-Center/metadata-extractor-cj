/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

public class PngColorType {

    /**
     * Each pixel is a greyscale sample.
     */
    public static let GREYSCALE: PngColorType = PngColorType(0, "Greyscale", [1,2,4,8,16])

    /**
     * Each pixel is an R,G,B triple.
     */
    public static let TRUE_COLOR: PngColorType = PngColorType(2, "True Color", [8,16])

    /**
     * Each pixel is a palette index. Seeing this value indicates that a <code>PLTE</code> chunk shall appear.
     */
    public static let INDEXED_COLOR: PngColorType = PngColorType(3, "Indexed Color", [1,2,4,8])

    /**
     * Each pixel is a greyscale sample followed by an alpha sample.
     */
    public static let GREYSCALE_WITH_ALPHA: PngColorType = PngColorType(4, "Greyscale with Alpha", [8,16])

    /**
     * Each pixel is an R,G,B triple followed by an alpha sample.
     */
    public static let TRUE_COLOR_WITH_ALPHA: PngColorType = PngColorType(6, "True Color with Alpha", [8,16])


    public static func fromNumericValue(numericValue: Int32): PngColorType {
        match (numericValue) {
            case 0 => return GREYSCALE
            case 2 => return TRUE_COLOR
            case 3 => return INDEXED_COLOR
            case 4 => return GREYSCALE_WITH_ALPHA
            case 6 => return TRUE_COLOR_WITH_ALPHA
            case _ => return PngColorType(numericValue, "Unknown (" + "${numericValue}" + ")", Array<Int32>())
        }
    }

    private var _numericValue: Int32
    private var _description: String
    private var _allowedBitDepths: Array<Int32>

    private PngColorType(numericValue: Int32, description: String,allowedBitDepths: Array<Int32>) {
        _numericValue = numericValue
        _description = description
        _allowedBitDepths = allowedBitDepths
    }

    public func getNumericValue(): Int32 {
        return _numericValue
    }


    public func getDescription(): String {
        return _description
    }

    public func getAllowedBitDepths(): Array<Int32> {
        return _allowedBitDepths
    }
}