/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.bmp

import metadata_extractor4cj.tools.*
import std.math.*

public class BmpHeaderDescriptor <: TagDescriptor<BmpHeaderDirectory> {
    public init(directory: BmpHeaderDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): String {
        match (tagType) {
            case -2 => return getBitmapTypeDescription()
            case 5 => return getCompressionDescription()
            case 10 => return getRenderingDescription()
            case 11 => return getColorEncodingDescription()
            case 12 | 13 | 14 | 15 => 
                return formatHex(_directory.getLongObject(tagType), 8)
            case 16 => return getColorSpaceTypeDescription()
            case 17 | 18 | 19 => 
                return formatFixed1616(_directory.getLongObject(tagType))
            case 20 => return getRenderingIntentDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getBitmapTypeDescription(): String {
        try {
            let bitmapType = (_directory as BmpHeaderDirectory).getOrThrow().getBitmapType()
            if(let Some(v) <- bitmapType) {
                return v.toString()
            } else {
                return "None"
            }
        } catch (e: Exception) {
            return "None"
        }
    }

    public func getCompressionDescription(): String {
        let compression = (_directory as BmpHeaderDirectory).getOrThrow().getCompression()
        if (let Some(v) <- compression) {
            return v.toString()
        }
        let value = _directory.getInteger(BmpHeaderDirectory.TAG_COMPRESSION)
        return if (value == 0) { "" } else { "Illegal value 0x" + value.format("x") }
    }

    public func getRenderingDescription(): String {
        try {
            let renderingHalftoningAlgorithm = (_directory as BmpHeaderDirectory).getOrThrow().getRendering()
            if(let Some(v) <- renderingHalftoningAlgorithm) {
                return v.toString()
            } else {
                return "None"
            }
        } catch (e: Exception) {
            return "None"
        }
    }

    public func getColorEncodingDescription(): String {
        try {
            let colorEncoding = (_directory as BmpHeaderDirectory).getOrThrow().getColorEncoding()
            if(let Some(v) <- colorEncoding) {
                return v.toString()
            } else {
                return "None"
            }
        } catch (e: Exception) {
            return "None"
        }
    }

    public func getColorSpaceTypeDescription(): String {
        try {
            let colorSpaceType = (_directory as BmpHeaderDirectory).getOrThrow().getColorSpaceType()
            if (let Some(v) <- colorSpaceType) {
                v.toString()
            } else {
                "None"
            }
        } catch (e: Exception) {
            return "None"
        }
    }

    public func getRenderingIntentDescription(): String {
        try {
            let renderingIntent = (_directory as BmpHeaderDirectory).getOrThrow().getRenderingIntent()
            if (let Some(v) <- renderingIntent) {
                v.toString()
            } else {
                "None"
            }
        } catch (e: Exception) {
            return "None"
        }
    }

    public static func formatHex(value: Int32, digits: Int64): String {
        return formatHex(Int64(value) & 0xFFFFFFFF, digits)
    }

    public static func formatHex(value: Int64, digits: Int64): String {
        if (digits <= 0) {
            throw IllegalArgumentException("digits <= 0")
        }
        let tmps = if (value.format("#X")[0..1] == "-") {
            value.format("#X").replace("-", "")
        } else {
            value.format("#X")
        }
        if (tmps.size-2 >= digits) {
            return tmps.replace("0X", "0x")
        } else {
            let tmpslength = digits + 2
            let tmpsdatas = tmps.toArray()
            var src = Array<Byte>(tmpslength ,repeat:0)
            let lengths = tmpslength - tmps.size
            src[0] = tmpsdatas[0]
            src[1] = b'x'
            for (i in 2..(lengths + 2)) {
                src[i] = b'0'
            }
            for (i in (lengths + 2)..tmpslength) {
                src[i] = tmpsdatas[i-lengths]
            }
            var datss = unsafe {String.fromUtf8Unchecked(src)}
            return datss
        }
    }

    public static func formatFixed1616(value: Int32): String {
        return formatFixed1616(Int64(value) & 0xFFFFFFFF)
    }

    public static func formatFixed1616(value: Int64): String {
        let d = Float64(value) / Float64(0x10000)
        let formats = decimalFormat3(d)
        return formats
    }

}

public func decimalFormat3(num: Float64): String {
    let str = "${num}"
    let list = str.split(".")
    let a = list[0]
    let b = list[1][0..3]
    if(b == "999") {
        return "${Int64(round(num))}"
    } else {
        let datas = (a + "." + b)
        if (b == "000") {
            return datas.removeSuffix(".000")
        }
        if (b[1..3] == "00") {
            return datas.removeSuffix("00")
        }
        if (b[2..3] == "0") {
            return datas.removeSuffix("0")
        }
        return datas
    }
}
