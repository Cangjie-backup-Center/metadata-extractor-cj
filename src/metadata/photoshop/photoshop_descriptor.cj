/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class PhotoshopDescriptor <: TagDescriptor<PhotoshopDirectory> {

    private static let _class_Name = "PhotoshopDescriptor"

    public func getClassName():String {
        return _class_Name
    }

    public init(directory: PhotoshopDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x040C | 0x0409 =>
                return getThumbnailDescription(tagType)
            case 0x040B | 0x03EA => return getSimpleString(tagType)
            case 0x0404 =>
                return getBinaryDataString(tagType)
            case 0x041A => return getSlicesDescription()
            case 0x0421 => return getVersionDescription()
            case 0x040A => return getBoolString(tagType)
            case 0x03ED => return getResolutionInfoDescription()
            case 0x040D | 0x0419 | 0x041E | 0x0414 => return get32BitNumberString(tagType)
            case 0x0406 => return getJpegQualityString()
            case 0x0426 => return getPrintScaleDescription()
            case 0x0428 => return getPixelAspectRatioString()
            case 0x0BB7 => return getClippingPathNameString(tagType)
            case _ => 
                if (tagType >= 0x07D0 && tagType <= 0x0BB6) {
                    return getPathString(tagType)
                }
            return super.getDescription(tagType)
        }
    }

    public func getJpegQualityString(): ?String {
        try {
            if(let Some(b) <- _directory.getByteArray(PhotoshopDirectory.TAG_JPEG_QUALITY)){
                let reader = ByteArrayReader(b)
                let q = reader.getUInt16(0)
                let f = reader.getUInt16(2)
                let s = reader.getUInt16(4)
                let q1 = if (q <= 0xFFFF && q >= 0xFFFD) { q - 0xFFFC } else { if (q <= 8) { q + 4 } else { q } }
                var quality: String = ""
                match (q) {
                    case 0xFFFD | 0xFFFE | 0xFFFF | 0 => quality = "Low"
                    case 1 | 2 | 3 => quality = "Medium"
                    case 4 | 5 => quality = "High"
                    case 6 | 7 | 8 => quality = "Maximum"
                    case _ => quality = "Unknown"
                }
                var format: String = ""
                match (f) {
                    case 0x0000 => format = "Standard"
                    case 0x0001 => format = "Optimised"
                    case 0x0101 => format = "Progressive"
                    case _ => format = "Unknown ${f.format("#4x")}"
                }
                var scans: String = ""
                if(s >=1 && s <= 3) {
                    scans = "${s+2}"
                }else{
                    scans = "Unknown ${f.format("#4x")}"
                }
                return "${q1} (${quality}), ${format} format,  ${scans} scans"
                }
            return  return _directory.getString(PhotoshopDirectory.TAG_JPEG_QUALITY)
        } catch (e: IOException) {
            return None
        }
    }

    public func getPixelAspectRatioString(): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(PhotoshopDirectory.TAG_PIXEL_ASPECT_RATIO)){
                let reader = ByteArrayReader(bytes)
                let d = reader.getDouble64(4)
                return "${OtherUtil.decimalFormatMath(d, "0.0")}"
            }
            return None
        } catch (e: Exception) {
            return None
        }
    }

    public func getPrintScaleDescription(): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(PhotoshopDirectory.TAG_PRINT_SCALE)){
                let reader = ByteArrayReader(bytes)
                let style = reader.getInt32(0)
                let locX = reader.getFloat32(2)
                let locY = reader.getFloat32(6)
                let scale = reader.getFloat32(10)
                match (style) {
                    case 0 => return "Centered, Scale ${OtherUtil.decimalFormatMath(Float64(scale),"0.#")}"
                    case 1 => return "Size to fit"
                    case 2 => return "User defined, X:${locX} Y:${locY}, Scale:${scale}"
                    case _ => return "Unknown ${style},  X:${locX} Y:${locY}, Scale:${scale}"
                }
            }
            return None
        } catch (e: Exception) {
            return None
        }
    }

    public func getResolutionInfoDescription(): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(PhotoshopDirectory.TAG_RESOLUTION_INFO)){
                let reader = ByteArrayReader(bytes)
                let resX = reader.getS15Fixed16(0)
                let resY = reader.getS15Fixed16(8)
                return "${OtherUtil.decimalFormat(Float64(resX),"0.##")}x${OtherUtil.decimalFormat(Float64(resY),"0.##")} DPI"
            }
            return None
        } catch (e: Exception) {
            return None
        }
    }

    public func getVersionDescription(): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(PhotoshopDirectory.TAG_VERSION)){
                let reader = ByteArrayReader(bytes)
                var pos : Int32 = 0
                let ver : Int32  = reader.getInt32(0)
                pos += 4
                pos++
                let readerLength : Int32 = reader.getInt32(5)
                pos += 4
                let readerStr : String = reader.getString(9, readerLength * 2, Charsets.UTF16BE)
                pos += readerLength * 2
                let writerLength : Int32  = reader.getInt32(pos)
                pos += 4
                let writerStr : String  = reader.getString(pos, writerLength * 2, Charsets.UTF16BE)
                pos += writerLength * 2
                let fileVersion : Int32  = reader.getInt32(pos)
                return "${ver} (${readerStr}, ${writerStr}) ${fileVersion}"
            }
            return None
        } catch (e: IOException) {
            return None
        }
    }

    public func getSlicesDescription(): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(PhotoshopDirectory.TAG_SLICES)){
                let reader = ByteArrayReader(bytes)
                let nameLength = reader.getInt32(20)
                let name = reader.getString(24, nameLength * 2, Charsets.UTF16BE)
                let pos = 24 + nameLength * 2
                let sliceCount = reader.getInt32(pos)
                return "${name} (${reader.getInt32(4)},${reader.getInt32(8)},${reader.getInt32(12)},${reader.getInt32(16)}) ${sliceCount} Slices"
            }
            return None
        } catch (e: IOException) {
            return None
        }
    }

    public func getThumbnailDescription(tag: Int32): ?String {
        try {
            if(let Some(v) <- _directory.getByteArray(tag)){
                let reader = ByteArrayReader(v)
                let format = reader.getInt32(0)
                let width = reader.getInt32(4)
                let height = reader.getInt32(8)
                let totalSize = reader.getInt32(16)
                let compSize = reader.getInt32(20)
                let bpp = reader.getInt32(24)
                if(format == 1){
                    return "JpegRGB, ${width}x${height}, Decomp ${totalSize} bytes, ${bpp} bpp, ${compSize} bytes"
                }else{
                    return "RawRGB, ${width}x${height}, Decomp ${totalSize} bytes, ${bpp} bpp, ${compSize} bytes"
                }
            }
            return None
        } catch (e: IOException) {
            return None
        }
    }

    private func getBoolString(tag: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tag)){
            if (bytes.size == 0) {
                return None
            }
            return if (bytes[0] == 0) { "No" } else { "Yes" }
        }
        return None
    }

    private func get32BitNumberString(tag: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tag)){
            let reader = ByteArrayReader(bytes)
            return "${reader.getInt32(0)}"
        }
        return None
    }

    private func getSimpleString(tagType: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tagType)){
            return String.fromUtf8(bytes)
        }
        return None
    }

    private func getBinaryDataString(tagType: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tagType)){
            return "${bytes.size} bytes binary data"
        }
        return None
    }

    public func getClippingPathNameString(tagType: Int32): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(tagType)){
                let reader = ByteArrayReader(bytes)
                let length = Int32(reader.getByte(Int32(reader.getLength()) - 1))
                return String.fromUtf8(reader.getBytes(1,length))
            }
            return None
        } catch (e: Exception) {
            return None
        }
    }

    public func getPathString(tagType: Int32): ?String {
        try {
            if(let Some(bytes) <- _directory.getByteArray(tagType)){
                let reader = ByteArrayReader(bytes)
                let length = Int64(reader.getLength() - Int64(reader.getByte(Int32(reader.getLength()) - 1) - 1)) / 26
                var fillRecord: String = ""
                var cSubpath: Subpath = Subpath()
                var oSubpath: Subpath = Subpath()
                var paths = ArrayList<Subpath>()
                for (i in 0..length) {
                    let recordSpacer = 26 * i
                    let selector = reader.getInt16(Int32(recordSpacer))
                    match (selector) {
                        case 0 =>
                            if (cSubpath.size() != 0) {
                                paths.add(cSubpath)
                            }
                            cSubpath = Subpath("Closed Subpath")
                        case 1 | 2 =>
                            let knot: Knot
                            if (selector == 1) {
                                knot = Knot("Linked")
                            } else {
                                knot = Knot("Unlinked")
                            }
                            for (j in 0..6) {
                                knot.setPoint(j, Float64(Int64(reader.getInt8(Int32((j * 4) + 2 + recordSpacer))) + Int64((reader.getInt24(Int32((j * 4) + 3 + recordSpacer))))) / pow(2.0, 24.0))
                            }
                            cSubpath.add(knot)
                        case 3 =>
                            if (oSubpath.size() != 0) {
                                paths.add(oSubpath)
                            }
                            oSubpath = Subpath("Open Subpath")
                        case 4 | 5 =>
                            let knot: Knot
                            if (selector == 4) {
                                knot = Knot("Linked")
                            } else {
                                knot = Knot("Unlinked")
                            }
                            for (j in 0..6) {
                                knot.setPoint(j, Float64(Int64(reader.getInt8(Int32((j * 4) + 2 + recordSpacer))) + Int64((reader.getInt24(Int32((j * 4) + 3 + recordSpacer))))) / pow(2.0, 24.0))
                            }
                            oSubpath.add(knot)
                        case 6 => ()
                        case 7 =>
                            ()
                        case 8 =>
                            if (reader.getInt16(2 + Int32(recordSpacer)) == 1) {
                                fillRecord = "with all pixels"
                            } else {
                                fillRecord = "without all pixels"
                            }
                        case _ => ()
                    }
                }
                if (cSubpath.size() != 0) {
                    paths.add(cSubpath)
                }
                if (oSubpath.size() != 0) {
                    paths.add(oSubpath)
                }
                let nameLength = reader.getByte(Int32(reader.getLength()) - 1)
                let name = reader.getString((Int32(reader.getLength()) - Int32(nameLength) - 1), Int32(nameLength), Charsets.UTF8)
                var str = StringBuilder()
                str.append("\"${name}\" having")
                if (fillRecord.isEmpty()) {
                    str.append("initial fill rule \"${fillRecord}\" and ")
                }
                if(paths.size == 1){
                    str.append("${paths.size} subpath:")
                }else{
                    str.append("${paths.size} subpaths:")
                }
                for (path in paths) {
                    if(paths.size == 1){
                         str.append("\n- ${path.getType()} with ${paths.size} knot:")
                    }else{
                        str.append("\n- ${path.getType()} with ${paths.size} knots:")
                    }
                    for (knot in path.getKnots()) {
                        str.append("\n  - ${knot.getType()}")
                        str.append(" (${knot.getPoint(0)},${knot.getPoint(1)})")
                        str.append(" (${knot.getPoint(2)},${knot.getPoint(3)})")
                        str.append(" (${knot.getPoint(4)},${knot.getPoint(5)})")
                    }
                }
                return str.toString()
                }
            return None
        } catch (e: Exception) {
            return None
        }
    }
}
