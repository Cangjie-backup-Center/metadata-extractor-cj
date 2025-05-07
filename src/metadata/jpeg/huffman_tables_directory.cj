/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*
import std.collection.*


public class HuffmanTablesDirectory <: Directory {

    private static let _class_Name = "HuffmanTablesDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_NUMBER_OF_TABLES:Int32 = 1

    static let TYPICAL_LUMINANCE_DC_LENGTHS: Array<Byte> = [0x00,  0x01,  0x05,  0x01,  0x01,  0x01,  0x01,  0x01,
         0x01,  0x00,  0x00,  0x00,  0x00,  0x00,  0x00,  0x00]

    static let TYPICAL_LUMINANCE_DC_VALUES: Array<Byte> = [ 0x00,  0x01,  0x02,  0x03,  0x04,  0x05,  0x06,  0x07,
         0x08,  0x09,  0x0A,  0x0B]

    static let TYPICAL_CHROMINANCE_DC_LENGTHS: Array<Byte> =  [0x00,  0x03,  0x01,  0x01,  0x01,  0x01,  0x01,  0x01,
         0x01,  0x01,  0x01,  0x00,  0x00,  0x00,  0x00,  0x00]

    static let TYPICAL_CHROMINANCE_DC_VALUES: Array<Byte> = [ 0x00,  0x01,  0x02,  0x03,  0x04,  0x05,  0x06,  0x07,
         0x08,  0x09,  0x0A,  0x0B]

    static let TYPICAL_LUMINANCE_AC_LENGTHS: Array<Byte> = [ 0x00,  0x02,  0x01,  0x03,  0x03,  0x02,  0x04,  0x03,
         0x05,  0x05,  0x04,  0x04,  0x00,  0x00,  0x01,  0x7D]

    static let TYPICAL_LUMINANCE_AC_VALUES: Array<Byte> = [
             0x01,  0x02,  0x03,  0x00,  0x04,  0x11,  0x05,  0x12,
             0x21,  0x31,  0x41,  0x06,  0x13,  0x51,  0x61,  0x07,
             0x22,  0x71,  0x14,  0x32,  0x81,  0x91,  0xA1,  0x08,
             0x23,  0x42,  0xB1,  0xC1,  0x15,  0x52,  0xD1,  0xF0,
             0x24,  0x33,  0x62,  0x72,  0x82,  0x09,  0x0A,  0x16,
             0x17,  0x18,  0x19,  0x1A,  0x25,  0x26,  0x27,  0x28,
             0x29,  0x2A,  0x34,  0x35,  0x36,  0x37,  0x38,  0x39,
             0x3A,  0x43,  0x44,  0x45,  0x46,  0x47,  0x48,  0x49,
             0x4A,  0x53,  0x54,  0x55,  0x56,  0x57,  0x58,  0x59,
             0x5A,  0x63,  0x64,  0x65,  0x66,  0x67,  0x68,  0x69,
             0x6A,  0x73,  0x74,  0x75,  0x76,  0x77,  0x78,  0x79,
             0x7A,  0x83,  0x84,  0x85,  0x86,  0x87,  0x88,  0x89,
             0x8A,  0x92,  0x93,  0x94,  0x95,  0x96,  0x97,  0x98,
             0x99,  0x9A,  0xA2,  0xA3,  0xA4,  0xA5,  0xA6,  0xA7,
             0xA8,  0xA9,  0xAA,  0xB2,  0xB3,  0xB4,  0xB5,  0xB6,
             0xB7,  0xB8,  0xB9,  0xBA,  0xC2,  0xC3,  0xC4,  0xC5,
             0xC6,  0xC7,  0xC8,  0xC9,  0xCA,  0xD2,  0xD3,  0xD4,
             0xD5,  0xD6,  0xD7,  0xD8,  0xD9,  0xDA,  0xE1,  0xE2,
             0xE3,  0xE4,  0xE5,  0xE6,  0xE7,  0xE8,  0xE9,  0xEA,
             0xF1,  0xF2,  0xF3,  0xF4,  0xF5,  0xF6,  0xF7,  0xF8,
             0xF9,  0xFA
    ]

    static let TYPICAL_CHROMINANCE_AC_LENGTHS: Array<Byte> = [  0x00,  0x02,  0x01,  0x02,  0x04,  0x04,  0x03,  0x04,
         0x07,  0x05,  0x04,  0x04,  0x00,  0x01,  0x02,  0x77]

    static let TYPICAL_CHROMINANCE_AC_VALUES: Array<Byte> = [
         0x00,  0x01,  0x02,  0x03,  0x11,  0x04,  0x05,  0x21,
         0x31,  0x06,  0x12,  0x41,  0x51,  0x07,  0x61,  0x71,
         0x13,  0x22,  0x32,  0x81,  0x08,  0x14,  0x42,  0x91,
         0xA1,  0xB1,  0xC1,  0x09,  0x23,  0x33,  0x52,  0xF0,
         0x15,  0x62,  0x72,  0xD1,  0x0A,  0x16,  0x24,  0x34,
         0xE1,  0x25,  0xF1,  0x17,  0x18,  0x19,  0x1A,  0x26,
         0x27,  0x28,  0x29,  0x2A,  0x35,  0x36,  0x37,  0x38,
         0x39,  0x3A,  0x43,  0x44,  0x45,  0x46,  0x47,  0x48,
         0x49,  0x4A,  0x53,  0x54,  0x55,  0x56,  0x57,  0x58,
         0x59,  0x5A,  0x63,  0x64,  0x65,  0x66,  0x67,  0x68,
         0x69,  0x6A,  0x73,  0x74,  0x75,  0x76,  0x77,  0x78,
         0x79,  0x7A,  0x82,  0x83,  0x84,  0x85,  0x86,  0x87,
         0x88,  0x89,  0x8A,  0x92,  0x93,  0x94,  0x95,  0x96,
         0x97,  0x98,  0x99,  0x9A,  0xA2,  0xA3,  0xA4,  0xA5,
         0xA6,  0xA7,  0xA8,  0xA9,  0xAA,  0xB2,  0xB3,  0xB4,
         0xB5,  0xB6,  0xB7,  0xB8,  0xB9,  0xBA,  0xC2,  0xC3,
         0xC4,  0xC5,  0xC6,  0xC7,  0xC8,  0xC9,  0xCA,  0xD2,
         0xD3,  0xD4,  0xD5,  0xD6,  0xD7,  0xD8,  0xD9,  0xDA,
         0xE2,  0xE3,  0xE4,  0xE5,  0xE6,  0xE7,  0xE8,  0xE9,
         0xEA,  0xF2,  0xF3,  0xF4,  0xF5,  0xF6,  0xF7,  0xF8,
         0xF9,  0xFA
    ]


    protected let tables = ArrayList<HuffmanTable>(4)

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_NUMBER_OF_TABLES, "Number of Tables");
    }

    public init() {
        super()
        this.setDescriptor<HuffmanTablesDirectory>(HuffmanTablesDescriptor(this))
    }

    public override func getName(): String {
        return "Huffman"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getTable(tableNumber: Int32): HuffmanTable {
        return tables[Int64(tableNumber)]
    }

    public func getNumberOfTables(): Int32 {
        return getInt(HuffmanTablesDirectory.TAG_NUMBER_OF_TABLES).getOrThrow()
    }

    public func getTables(): ArrayList<HuffmanTable> {
        return tables
    }

    /**
     * Evaluates whether all the tables in this {@link HuffmanTablesDirectory}
     * are "typical" Huffman tables.
     * <p>
     * "Typical" has a special meaning in this context as the JPEG standard
     * (ISO/IEC 10918 or ITU-T T.81) defines 4 Huffman tables that has been
     * developed from the average statistics of a large set of images with 8-bit
     * precision. Using these instead of calculating the optimal Huffman tables
     * for a given image is faster, and is preferred by many hardware encoders
     * and some hardware decoders.
     * <p>
     * Even though the JPEG standard doesn't define these as "standard tables"
     * and requires a decoder to be able to read any valid Huffman tables, some
     * are in reality limited decoding images using these "typical" tables.
     * Standards like DCF (Design rule for Camera File system) and DLNA (Digital
     * Living Network Alliance) actually requires any compliant JPEG to use only
     * the "typical" Huffman tables.
     * <p>
     * This is also related to the term "optimized" JPEG. An "optimized" JPEG is
     * a JPEG that doesn't use the "typical" Huffman tables.
     *
     * @return Whether or not all the tables in this
     *         {@link HuffmanTablesDirectory} are the predefined "typical"
     *         Huffman tables.
     */
    public func isTypical(): Bool {
        if (Int64(tables.size) == 0) {
            return false
        }
        for (table in tables) {
            if (!table.isTypical()) {
                return false
            }
        }
        return true
    }

    /**
     * The opposite of {@link #isTypical()}.
     *
     * @return Whether or not the tables in this {@link HuffmanTablesDirectory}
     *         are "optimized" - which means that at least one of them aren't
     *         one of the "typical" Huffman tables.
     */
    public func isOptimized(): Bool {
        return !isTypical()
    }
}


public class HuffmanTable {
    private let _tableLength: Int32

    private let _tableClass: HuffmanTableClass

    private let _tableDestinationId: Int32

    private let _lengthBytes: Array<UInt8>

    private let _valueBytes: Array<UInt8>

    public init(tableClass: HuffmanTableClass, tableDestinationId: Int32, lengthBytes: Array<UInt8>, valueBytes: Array<UInt8>) {
        if (Some(lengthBytes).isNone()) {
            throw IllegalArgumentException("lengthBytes cannot be null.")
        }
        if (Some(valueBytes).isNone()) {
            throw IllegalArgumentException("valueBytes cannot be null.")
        }
        _tableClass = tableClass
        _tableDestinationId = tableDestinationId
        _lengthBytes = lengthBytes
        _valueBytes = valueBytes
        _tableLength = Int32(_valueBytes.size + 17)
    }

        /**
         * @return The table length in bytes.
         */
    public func getTableLength(): Int32 {
        return _tableLength
    }

        /**
         * @return A byte array with the L values for this table.
         */
    public func getTableClass(): HuffmanTableClass {
        return _tableClass
    }

        /**
         * @return the the destination identifier for this table.
         */
    public func getTableDestinationId(): Int32 {
        return _tableDestinationId
    }

        /**
         * @return A byte array with the V values for this table.
         */
    public func getLengthBytes(): Array<UInt8> {
        let result = Array<UInt8>(_lengthBytes.size, repeat: 0)
        _valueBytes.copyTo(result, 0, 0, _lengthBytes.size)
        return result
    }

    public func getValueBytes(): Array<UInt8> {
        let result = Array<UInt8>(_lengthBytes.size, repeat: 0)
        _valueBytes.copyTo(result, 0, 0, _valueBytes.size)
        return result
    }

        /**
         * Evaluates whether this table is a "typical" Huffman table.
         * <p>
         * "Typical" has a special meaning in this context as the JPEG standard
         * (ISO/IEC 10918 or ITU-T T.81) defines 4 Huffman tables that has been
         * developed from the average statistics of a large set of images with
         * 8-bit precision. Using these instead of calculating the optimal
         * Huffman tables for a given image is faster, and is preferred by many
         * hardware encoders and some hardware decoders.
         * <p>
         * Even though the JPEG standard doesn't define these as
         * "standard tables" and requires a decoder to be able to read any valid
         * Huffman tables, some are in reality limited decoding images using
         * these "typical" tables. Standards like DCF (Design rule for Camera
         * File system) and DLNA (Digital Living Network Alliance) actually
         * requires any compliant JPEG to use only the "typical" Huffman tables.
         * <p>
         * This is also related to the term "optimized" JPEG. An "optimized"
         * JPEG is a JPEG that doesn't use the "typical" Huffman tables.
         *
         * @return Whether or not this table is one of the predefined "typical"
         *         Huffman tables.
         */
    public func isTypical(): Bool {
        match(_tableClass){
            case HuffmanTableClass.DC => 
                return _lengthBytes==HuffmanTablesDirectory.TYPICAL_LUMINANCE_DC_LENGTHS && 
                    _valueBytes==HuffmanTablesDirectory.TYPICAL_LUMINANCE_DC_VALUES || 
                    _lengthBytes==HuffmanTablesDirectory.TYPICAL_CHROMINANCE_DC_LENGTHS && 
                    _valueBytes==HuffmanTablesDirectory.TYPICAL_CHROMINANCE_DC_VALUES
            case HuffmanTableClass.AC => 
                return _lengthBytes==HuffmanTablesDirectory.TYPICAL_LUMINANCE_AC_LENGTHS && 
                _valueBytes==HuffmanTablesDirectory.TYPICAL_LUMINANCE_AC_VALUES || 
                _lengthBytes==HuffmanTablesDirectory.TYPICAL_CHROMINANCE_AC_LENGTHS && 
                _valueBytes==HuffmanTablesDirectory.TYPICAL_CHROMINANCE_AC_VALUES
            case _ => return false
        }
    }

    public func isOptimized(): Bool {
        return !isTypical()
    }
}


public enum HuffmanTableClass{

    | DC
    | AC
    | UNKNOWN
  
    public static func typeOf(value: Int32): HuffmanTableClass {
        match (value) {
            case 0 => return DC
            case 1 => return AC
            case _ => return UNKNOWN
        }
    }
}
