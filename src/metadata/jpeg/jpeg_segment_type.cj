/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import std.collection.*

public class JpegSegmentType{
    public static let APP0:JpegSegmentType = JpegSegmentType("APP0", 0, UInt8(0xE0), true)

    public static let APP1:JpegSegmentType = JpegSegmentType("APP1", 1, UInt8(0xE1), true)

    public static let APP2:JpegSegmentType = JpegSegmentType("APP2", 2, UInt8(0xE2), true)

    public static let APP3:JpegSegmentType = JpegSegmentType("APP3", 3, UInt8(0xE3), true)

    public static let APP4:JpegSegmentType = JpegSegmentType("APP4", 4, UInt8(0xE4), true)

    public static let APP5:JpegSegmentType = JpegSegmentType("APP5", 5, UInt8(0xE5), true)

    public static let APP6:JpegSegmentType = JpegSegmentType("APP6", 6, UInt8(0xE6), true)

    public static let APP7:JpegSegmentType = JpegSegmentType("APP7", 7, UInt8(0xE7), true)

    public static let APP8:JpegSegmentType = JpegSegmentType("APP8", 8, UInt8(0xE8), true)

    public static let APP9:JpegSegmentType = JpegSegmentType("APP9", 9, UInt8(0xE9), true)

    public static let APPA:JpegSegmentType = JpegSegmentType("APPA", 10, UInt8(0xEA), true)

    public static let APPB:JpegSegmentType = JpegSegmentType("APPB", 11, UInt8(0xEB), true)

    public static let APPC:JpegSegmentType = JpegSegmentType("APPC", 12, UInt8(0xEC), true)

    public static let APPD:JpegSegmentType = JpegSegmentType("APPD", 13, UInt8(0xED), true)

    public static let APPE:JpegSegmentType = JpegSegmentType("APPE", 13, UInt8(0xEE), true)

    public static let APPF:JpegSegmentType = JpegSegmentType("APPF", 14, UInt8(0xEF), true)

    public static let SOI:JpegSegmentType = JpegSegmentType("SOI", 15, UInt8(0xD8), false)

    public static let DQT:JpegSegmentType = JpegSegmentType("DQT", 16, UInt8(0xDB), false)

    public static let DNL:JpegSegmentType = JpegSegmentType("DNL", 17, UInt8(0xDC), false)

    public static let DRI:JpegSegmentType = JpegSegmentType("DRI", 18, UInt8(0xDD), false)

    public static let DHP:JpegSegmentType = JpegSegmentType("DHP", 19, UInt8(0xDE), false)

    public static let EXP:JpegSegmentType = JpegSegmentType("EXP", 20, UInt8(0xDF), false)

    public static let DHT:JpegSegmentType = JpegSegmentType("DHT", 21, UInt8(0xC4), false)

    public static let DAC:JpegSegmentType = JpegSegmentType("DAC", 22, UInt8(0xCC), false)

    public static let SOF0:JpegSegmentType = JpegSegmentType("SOF0", 23, UInt8(0xC0), true)

    public static let SOF1:JpegSegmentType = JpegSegmentType("SOF1", 24, UInt8(0xC1), true)

    public static let SOF2:JpegSegmentType = JpegSegmentType("SOF2", 25, UInt8(0xC2), true)

    public static let SOF3:JpegSegmentType = JpegSegmentType("SOF3", 26, UInt8(0xC3), true)
    public static let SOF5:JpegSegmentType = JpegSegmentType("SOF5", 27, UInt8(0xC5), true)
    public static let SOF6:JpegSegmentType = JpegSegmentType("SOF6", 28, UInt8(0xC6), true)
    public static let SOF7:JpegSegmentType = JpegSegmentType("SOF7", 29, UInt8(0xC7), true)

    public static let JPG:JpegSegmentType = JpegSegmentType("JPG", 30, UInt8(0xC8), true)

    public static let SOF9:JpegSegmentType = JpegSegmentType("SOF9", 31, UInt8(0xC9), true)

    public static let SOF10:JpegSegmentType = JpegSegmentType("SOF10", 32, UInt8(0xCA), true)

    public static let SOF11:JpegSegmentType = JpegSegmentType("SOF11", 33, UInt8(0xCB), true)

    public static let SOF13:JpegSegmentType = JpegSegmentType("SOF13", 34, UInt8(0xCD), true)

    public static let SOF14:JpegSegmentType = JpegSegmentType("SOF14", 35, UInt8(0xCE), true)

    public static let SOF15:JpegSegmentType = JpegSegmentType("SOF15", 36, UInt8(0xCF), true)

    public static let COM:JpegSegmentType = JpegSegmentType("COM", 37, UInt8(0xFE), true)


    public static let canContainMetadataTypes: ArrayList<JpegSegmentType> = ArrayList<JpegSegmentType>()


    static init() {
        canContainMetadataTypes.add(APP0)
        canContainMetadataTypes.add(APP1)
        canContainMetadataTypes.add(APP2)
        canContainMetadataTypes.add(APP3)
        canContainMetadataTypes.add(APP4)
        canContainMetadataTypes.add(APP5)
        canContainMetadataTypes.add(APP6)
        canContainMetadataTypes.add(APP7)
        canContainMetadataTypes.add(APP8)
        canContainMetadataTypes.add(APP9)
        canContainMetadataTypes.add(APPA)
        canContainMetadataTypes.add(APPB)
        canContainMetadataTypes.add(APPC)
        canContainMetadataTypes.add(APPD)
        canContainMetadataTypes.add(APPE)
        canContainMetadataTypes.add(APPF)
        canContainMetadataTypes.add(SOI)
        canContainMetadataTypes.add(DQT)
        canContainMetadataTypes.add(DNL)
        canContainMetadataTypes.add(DRI)
        canContainMetadataTypes.add(DHP)
        canContainMetadataTypes.add(EXP)
        canContainMetadataTypes.add(DHT)
        canContainMetadataTypes.add(DAC)
        canContainMetadataTypes.add(SOF0)
        canContainMetadataTypes.add(SOF1)
        canContainMetadataTypes.add(SOF2)
        canContainMetadataTypes.add(SOF3)
        canContainMetadataTypes.add(SOF5)
        canContainMetadataTypes.add(SOF6) 
        canContainMetadataTypes.add(SOF7) 
        canContainMetadataTypes.add(JPG) 
        canContainMetadataTypes.add(SOF9) 
        canContainMetadataTypes.add(SOF10) 
        canContainMetadataTypes.add(SOF11) 
        canContainMetadataTypes.add(SOF13) 
        canContainMetadataTypes.add(SOF14) 
        canContainMetadataTypes.add(SOF15) 
        canContainMetadataTypes.add(COM) 
    }

    public var _enum_name: String = ""

    public var _enum_ordinal: Int64 = 0

    public var byteValue: UInt8 = 0

    public var canContainMetadata: Bool = false

    private init(_enum_name: String, _enum_ordinal: Int64, byteValue: UInt8, canContainMetadata: Bool) {
        this._enum_name = _enum_name
        this._enum_ordinal = _enum_ordinal
        this.byteValue = byteValue
        this.canContainMetadata = canContainMetadata
    }

    private init(){}

    public static func fromByte(segmentTypeByte: UInt8): ?JpegSegmentType {
        for (segmentType in canContainMetadataTypes) {
            if (Int64(segmentType.byteValue) == Int64(segmentTypeByte)) {
                return segmentType
            }
        }
        return None
    }

    
    public func toString() :String{
        return "${_enum_name}"
    }
}
