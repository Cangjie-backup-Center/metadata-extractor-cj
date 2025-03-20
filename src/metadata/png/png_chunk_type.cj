/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import std.collection.*

public class PngChunkType <: Hashable & Equatable<PngChunkType>{

    private static let _identifiersAllowingMultiples: HashSet<String> = HashSet<String>(["IDAT", "sPLT", "iTXt", "tEXt", "zTXt"])
    
    public static let IHDR: PngChunkType = PngChunkType("IHDR")
    public static let PLTE: PngChunkType = PngChunkType("PLTE")
    public static let IDAT: PngChunkType = PngChunkType("IDAT", true)
    public static let IEND: PngChunkType = PngChunkType("IEND")

    public static let cHRM:  PngChunkType = PngChunkType("cHRM")
    public static let gAMA:  PngChunkType = PngChunkType("gAMA")
    public static let iCCP:  PngChunkType = PngChunkType("iCCP")
    public static let sBIT:  PngChunkType = PngChunkType("sBIT")
    public static let sRGB:  PngChunkType = PngChunkType("sRGB")
    public static let bKGD:  PngChunkType = PngChunkType("bKGD")
    public static let hIST:  PngChunkType = PngChunkType("hIST")
    public static let tRNS:  PngChunkType = PngChunkType("tRNS")
    public static let pHYs:  PngChunkType = PngChunkType("pHYs")
    public static let sPLT:  PngChunkType = PngChunkType("sPLT", true)
    public static let tIME:  PngChunkType = PngChunkType("tIME")
    public static let iTXt:  PngChunkType = PngChunkType("iTXt", true)
    public static let tEXt:  PngChunkType = PngChunkType("tEXt", true)
    public static let zTXt:  PngChunkType = PngChunkType("zTXt", true)
    public static let eXIf:  PngChunkType = PngChunkType("eXIf")

    private var _bytes: Array<Byte>
    private var _multipleAllowed: Bool

    public init (identifier: String) {
        this(identifier, false)
    }

    public init (identifier: String, multipleAllowed: Bool) {
        this._multipleAllowed = multipleAllowed
        try {
            var bytes = identifier.toArray()
            validateBytes(bytes)
            this._bytes = bytes
        } catch (e: Exception) {
            throw IllegalArgumentException("Unable to convert string code to bytes.")
        }
    }

    public init (bytes: Array<Byte>) {
        validateBytes(bytes)
        this._bytes = bytes
        this._multipleAllowed = false
        this._multipleAllowed = _identifiersAllowingMultiples.contains(getIdentifier())
    }

    private static func validateBytes(bytes: Array<Byte>) {
        if (bytes.size != 4) {
            throw PngProcessingException("PNG chunk type identifier must be four bytes in length")
        }

        for (b in bytes) {
            if (!isValidByte(b)) {
                throw PngProcessingException("PNG chunk type identifier may only contain alphabet characters")
            }
        }
    }

    public func isCritical(): Bool {
        return isUpperCase(_bytes[0])
    }

    public func isAncillary(): Bool {
        return !isCritical()
    }

    public func isPrivate(): Bool {
        return isUpperCase(_bytes[1])
    }

    public func isSafeToCopy(): Bool {
        return isLowerCase(_bytes[3])
    }

    public func areMultipleAllowed(): Bool {
        return _multipleAllowed
    }

    private static func isLowerCase(b: Byte): Bool {
        return (b & (1 << 5)) != 0
    }

    private static func isUpperCase(b: Byte): Bool {
        return (b & (1 << 5)) == 0
    }

    private static func isValidByte(b: Byte): Bool {
        return (b >= 65 && b <= 90) || (b >= 97 && b <= 122)
    }

    public func getIdentifier(): String {
        try {
            return  String.fromUtf8(this._bytes)
        } catch (e: Exception) {

            return "Invalid object instance";
        }
    }

    public func toString(): String {
        return getIdentifier()
    }

    public func equals(o: PngChunkType): Bool {
        if (refEq(this, o)) {
            return true
        } else  {
            return this._bytes == o._bytes
        }
    }

    public func hashCode(): Int64{
        if (_bytes.isEmpty()) {
            return 0
        }
        var result = 1
        for (element in _bytes){
            result = 31 * result + Int64(element)
        }
        return result
    }

    public operator func == (obj: PngChunkType) {
        return equals(obj)
    }

    public operator func != (obj: PngChunkType) {
        return equals(obj)
    }
}