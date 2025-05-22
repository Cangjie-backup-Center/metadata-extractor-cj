/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


/**
 * An enumeration of data formats used by the TIFF specification.
 *
 */
public class TiffDataFormat {
    public static let CODE_INT8_U : Int32 = 1

    public static let CODE_STRING : Int32 = 2

    public static let CODE_INT16_U : Int32 = 3

    public static let CODE_INT32_U : Int32 = 4

    public static let CODE_RATIONAL_U : Int32 = 5

    public static let CODE_INT8_S : Int32 = 6

    public static let CODE_UNDEFINED : Int32 = 7

    public static let CODE_INT16_S : Int32 = 8

    public static let CODE_INT32_S : Int32 = 9

    public static let CODE_RATIONAL_S : Int32 = 10

    public static let CODE_SINGLE : Int32 = 11

    public static let CODE_DOUBLE : Int32 = 12

    public static let INT8_U : TiffDataFormat = TiffDataFormat("BYTE", CODE_INT8_U, 1)

    public static let STRING : TiffDataFormat  = TiffDataFormat("STRING", CODE_STRING, 1)

    public static let INT16_U : TiffDataFormat  = TiffDataFormat("USHORT", CODE_INT16_U, 2)

    public static let INT32_U : TiffDataFormat  = TiffDataFormat("ULONG", CODE_INT32_U, 4)

    public static let RATIONAL_U : TiffDataFormat  = TiffDataFormat("URATIONAL", CODE_RATIONAL_U, 8)

    public static let INT8_S : TiffDataFormat  = TiffDataFormat("SBYTE", CODE_INT8_S, 1)

    public static let UNDEFINED : TiffDataFormat  = TiffDataFormat("UNDEFINED", CODE_UNDEFINED, 1)

    public static let INT16_S : TiffDataFormat  = TiffDataFormat("SSHORT", CODE_INT16_S, 2)

    public static let INT32_S : TiffDataFormat  = TiffDataFormat("SLONG", CODE_INT32_S, 4)

    public static let RATIONAL_S : TiffDataFormat  = TiffDataFormat("SRATIONAL", CODE_RATIONAL_S, 8)

    public static let SINGLE : TiffDataFormat  = TiffDataFormat("SINGLE", CODE_SINGLE, 4)

    public static let DOUBLE : TiffDataFormat  = TiffDataFormat("DOUBLE", CODE_DOUBLE, 8)

    private let _name: String

    private let _tiffFormatCode: Int32

    private let _componentSizeBytes: Int32

    public static func fromTiffFormatCode(tiffFormatCode: Int32): ?TiffDataFormat {
        match (tiffFormatCode) {
            case 1 => return INT8_U
            case 2 => return STRING
            case 3 => return INT16_U
            case 4 => return INT32_U
            case 5 => return RATIONAL_U
            case 6 => return INT8_S
            case 7 => return UNDEFINED
            case 8 => return INT16_S
            case 9 => return INT32_S
            case 10 => return RATIONAL_S
            case 11 => return SINGLE
            case 12 => return DOUBLE
            case _ => return None
        }
    }

    public init(name: String, tiffFormatCode: Int32, componentSizeBytes: Int32) {
        _name = name
        _tiffFormatCode = tiffFormatCode
        _componentSizeBytes = componentSizeBytes
    }

    public func getComponentSizeBytes(): Int32 {
        return _componentSizeBytes
    }

    public func getTiffFormatCode(): Int32 {
        return _tiffFormatCode
    }

    public func toString():String{
        return _name
    }
}
