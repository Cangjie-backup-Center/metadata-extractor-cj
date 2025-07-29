/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import std.time.*
import std.collection.*
import metadata_extractor4cj.lang.*
import metadata_extractor4cj.tools.OtherUtil
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import std.math.*
import std.convert.*

sealed abstract class ITagDescriptor {
    public func getDescription(tagType: Int32): ?String
}

/**
 * Base class for all tag descriptor classes.  Implementations are responsible for
 * providing the human-readable string representation of tag values stored in a directory.  The directory is provided to the tag descriptor via its constructor.
 *
 */
public open class TagDescriptor<T> <: ITagDescriptor {
    protected let _directory: Directory

    public init(directory: T) {
        _directory = (directory as Directory).getOrThrow()
    }

    public open func getDescription(tagType: Int32): ?String {
        let object = _directory.getObject(tagType)
        if(object is Unit){
            return None
        }
        if (let Some(opArr) <- (object as Array<UInt8>)) {
            let length = opArr.size
            if (length > 16) {
                return "[${length} values]"
            }
        }

        if (let Some(opdate) <- (object as DateTime)) {
            return OtherUtil.formatDateTimeToChinese(opdate)
        }
        return _directory.getString(tagType)
    }

    public static func convertBytesToVersionString(components: Array<Int32>, majorDigits: Int32): String {
        if (components.size == 0) {
            return ""
        }
        let version = StringBuilder()
        var length = components.size
        if(length > 4) {
            length = 4
        }
        for (i in 0..length) {
            if (Int32(i) == majorDigits) {
                version.append(r'.')
            }
            var scc = components[i]
            var c: Rune
            if (components[i] < 48) {
                c = Rune(scc+48)
            } else {
                c = Rune(scc)
            }
            if (i != 0 || c != r'0') {
                version.append(c)
            }
        }
        return version.toString()
    }

    protected func getVersionBytesDescription(tagType: Int32, majorDigits: Int32): ?String {
        if(let Some(values) <- _directory.getIntArray(tagType)){
            return convertBytesToVersionString(values, majorDigits)
        }
        return None
    }

    protected func getIndexedDescription(tagType: Int32, descriptions: Array<String>): ?String {
        return getIndexedDescription(tagType, 0, descriptions)
    }

    protected func getIndexedDescription(tagType: Int32, baseIndex: Int32, descriptions: Array<String>): ?String {
        // println("tagType: ${tagType},baseIndex: ${baseIndex}, descriptions: ${descriptions}")
        // println("_directory.getLongObject(tagType) = ${_directory.getString(tagType)}")
        let value = _directory.getString(tagType)
        if(value.isNone()) {
            return None
        }
        let index = value.getOrThrow()
        let arrayIndex = Int64.parse(index) - Int64(baseIndex)
        if (arrayIndex >= 0 && arrayIndex < descriptions.size) {
            let description = descriptions[Int64(arrayIndex)]
            if (description != "null") {
                return description
            }
        }
        return "Unknown (" + index + ")";
    }

    protected func getByteLengthDescription(tagType: Int32): ?String {
        if (let Some(bytes) <- _directory.getByteArray(tagType)) {
            if(bytes.size > 1){
                return "(${bytes.size} bytes)"
            }else{
                return "(1 byte)"
            }
        }
        return None
    }

    protected func getSimpleRational(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getRational(tagType)){
            return value.toSimpleString(true)
        }
        return None
    }

    protected func getDecimalRational(tagType: Int32, decimalPlaces: Int32): ?String {
        if(let Some(value) <- _directory.getRational(tagType)){
            return OtherUtil.decimalFormatMath(value.doubleValue(),OtherUtil.decimalPlacesToReservedDigits(decimalPlaces))
        }
        return None
    }

    protected func getFormattedInt(tagType: Int32, format: String): ?String {
        if(let Some(value) <- _directory.getInteger(tagType)){
            return "${value}"+format
        }
        return None
    }

    protected func getFormattedFloat(tagType: Int32, format: String): ?String {
        if(let Some(value) <- _directory.getFloatObject(tagType)){
            return value.format(format)
        }
        return None
    }

    protected func getFormattedString(tagType: Int32, format: String): ?String {
        if(let Some(value) <- _directory.getString(tagType)){
            return "${value} degrees"
        }
        return None
    }

    protected func getEpochTimeDescription(tagType: Int32): ?String {
        if(let Some(value) <- _directory.getLongObject(tagType)){
            return DateTime.ofEpoch(second: value / 10000000000000, nanosecond: 0).toString()
        }
        return None
    }

    protected func getBitFlagDescription(tagType: Int32, labels: Array<Any>): ?String {
        if(let Some(value) <- _directory.getInteger(tagType)){
            var tmpValue = value
            let parts = ArrayList<String>()
            var bitIndex = 0
            while (labels.size > bitIndex) {
                let labelObj = Some(labels[bitIndex])
                if (let Some(v) <- labelObj) {
                    let isBitSet = (tmpValue & 1) == 1
                    if (v is Array<String>) {
                        let labelPair = (v as Array<String>)??[]
                        if (!(labelPair.size == 2)) {
                            throw Exception("Unexpected label pair")
                        }
                        parts.add(labelPair[if (isBitSet) { 1 } else { 0 }])
                    } 
                    if(isBitSet && v is String){
                        parts.add((v as String)??"")
                    }
                }
                tmpValue = tmpValue >> 1
                bitIndex++
            }
            return StringUtil.join(parts,", ")
            }
        return None
    }

    protected func get7BitStringFromBytes(tagType: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tagType)){
            var length = Int64(bytes.size)
            for (index in 0..Int64(bytes.size)) {
                let i = Int64(bytes[index]) & 0xFF
                if (i == 0 || i > 0x7F) {
                    length = index
                    break
                }
            }
            var parts = Array<Byte>(length,repeat:0)
            bytes.copyTo(parts, 0, 0, length)
            return String.fromUtf8(parts)
            }
        return None
    }
    protected func getStringFromBytes(tag: Int32, cs: Charset): ?String {
        if(let Some(values) <- _directory.getByteArray(tag)){
            return OtherUtil.bytes2StringByChartSet(values,cs).trimAscii()
        }
        return None
    }

    protected func getRationalOrDoubleString(tagType: Int32): ?String {
        if(let Some(rational) <- _directory.getRational(tagType)){
            if (!refEq(rational, Rational(0, 0))) {
                return rational.toSimpleString(true)
            }
            if (let Some(d) <- _directory.getDoubleObject(tagType)){
                return OtherUtil.decimalFormat(d,"0.###")
            }
        }
        return None
    }

    protected static func getFStopDescription(fStop: Float64): String {
        return "f/" +  OtherUtil.decimalFormatMath(fStop,"0.0")
    }

    protected static func getFocalLengthDescription(mm: Float64): String {
        return OtherUtil.decimalFormatMath(mm,"0.#") + " mm"
    }

    protected func getLensSpecificationDescription(tag: Int32): ?String {
        if(let Some(values) <- _directory.getRationalArray(tag)){
            if (Int64(values.size) != 4 || (values[0].isZero() && values[2].isZero())) {
                return None
            }
            let sb = StringBuilder()
            if (values[0].equals(values[1])) {
                sb.append(values[0].toSimpleString(true))
                sb.append("mm")
            } else {
                sb.append(values[0].toSimpleString(true))
                sb.append(r'-')
                sb.append(values[1].toSimpleString(true))
                sb.append("mm")
            }
            if (!values[2].isZero()) {
                sb.append(r' ')
                if (values[2].equals(values[3])) {
                    sb.append(getFStopDescription(values[2].doubleValue()))
                } else {
                    sb.append("f/")
                    sb.append(OtherUtil.decimalFormatMath(values[2].doubleValue(),"0.0"))
                    sb.append(r'-')
                    sb.append(OtherUtil.decimalFormatMath(values[3].doubleValue(),"0.0"))
                }
            }
            return sb.toString()
            }
        return None
    }

    protected func getOrientationDescription(tag: Int32): ?String {
        return getIndexedDescription(tag, ["1", "Top, left side (Horizontal / normal)", "Top, right side (Mirror horizontal)", "Bottom, right side (Rotate 180)", "Bottom, left side (Mirror vertical)", "Left side, top (Mirror horizontal and rotate 270 CW)", "Right side, top (Rotate 90 CW)", "Right side, bottom (Mirror horizontal and rotate 90 CW)", "Left side, bottom (Rotate 270 CW)"])
    }

    protected func getShutterSpeedDescription(tag: Int32): ?String {
        if(let Some(apexValue) <- _directory.getFloatObject(tag)){
            if (apexValue <= 1.0) {
                let apexPower = Float64(1.0 / (exp(apexValue * Float32(log(2.0)))))
                let apexPower10 = round(Float64(apexPower) * 10.0)
                let fApexPower = Float32(apexPower10) / 10.0
                return OtherUtil.decimalFormat(Float64(fApexPower),"0.##") + " sec"
            } else {
                let apexPower = Int64(exp(apexValue * Float32(log(2.0))))
                return "1/" + apexPower.toString() + " sec"
            }
        }
        return None
    }

    protected func getEncodedTextDescription(tagType: Int32): ?String {
        if(let Some(commentBytes) <- _directory.getByteArray(tagType)){
            if (Int64(commentBytes.size) == 0) {
                return ""
            }
            let encodingMap: Map<String, String> = HashMap<String, String>()
            encodingMap.add("ASCII", "UTF-8")
            encodingMap.add("UNICODE", "UTF-16LE")
            encodingMap.add("JIS", "Shift-JIS")
            try {
                if (Int64(commentBytes.size) >= 10) {
                    var firstTenBytes = commentBytes[0..10]
                    let firstTenBytesString = String.fromUtf8(firstTenBytes)
                    var encodingNames = encodingMap.keys()
                    for (encodingName in encodingNames) {
                        let charset = encodingMap.get(encodingName)??"UTF-8"
                        let decoder =  (Charsets.forName(charset)??Charsets.UTF8).newDecoder()
                        if (firstTenBytesString.startsWith(encodingName)) {
                            for (j in Int64(encodingName.size)..10) {
                                let b = commentBytes[j]
                                if (b != 0 && b != 32){
                                    var decodeBytes = commentBytes[j..commentBytes.size]
                                    return decoder.decode(decodeBytes).trimAscii()
                                }
                            }
                            var decodeBytes = commentBytes[10..commentBytes.size - 10]
                            return decoder.decode(decodeBytes).trimAscii()
                        }
                    }
                }
                return Charsets.UTF8.newDecoder().decode(commentBytes).trimAscii()
            } catch (ex: UnsupportedException) {
                return None
            }
        }
        return None
    }
}
