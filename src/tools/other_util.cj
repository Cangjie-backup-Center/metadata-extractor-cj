/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.tools
import std.math.*
import std.collection.*
import std.time.*
import std.convert.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import metadata_extractor4cj.metadata.exception.MetadataException

public class OtherUtil{

    public static func decimalFormat(num:Float64,format:String):String{
        var cArray = ArrayList<Int64>()
        var str = StringBuilder()
        var multiple = 1.0
        match(format){
            case "0.0" => multiple = 10.0
            case "0.#" => multiple = 10.0
            case "0.##" => multiple = 100.0
            case "0.###" => multiple = 1000.0
            case "0.####" => multiple = 10000.0
            case _ => multiple = 1.0
        }
        var interger:Int64 = Int64(round(num))
        if(interger > Int64(num)){
            interger = interger-1
        }
        str.append(interger)
        var b = (Int64(round(num*multiple))-interger*Int64(multiple))
        if(b == 0){
            return str.toString()
        }
        str.append(".")
        while(b != 0){
            cArray.add(b%10)
            b = b/10
        }
        cArray.reverse()

        var arraySize = cArray.size
        var formatlength = format.size
        while(arraySize < (formatlength-2)){
             str.append(0)
             formatlength--
        }

        for(i in 0..cArray.size){
            str.append(cArray.get(i).getOrThrow())
        }
        return str.toString()
    }

    public static func decimalFormatMath(num:Float64,format:String):String{
        match(format){
            case "0.0" => return num.format(".1")
            case "0.#" => return num.format(".1")
            case "0.##" => return num.format(".2")
            case "0.###" => return num.format(".3")
            case "0.####" => return num.format(".4")
            case _ =>  return "${num}"
        }
    }

    public static func decimalPlacesToReservedDigits(decimalPlaces: Int32):String{
        match(decimalPlaces){
            case 1 => return "0.#"
            case 2 => return "0.##" 
            case 3 => return "0.###"
            case 4 => return "0.####"
            case _ =>  return "${decimalPlaces}"
        }
    }

    public static func formatDateTimeToChinese(dateTimeInput:DateTime):String{
        var str = StringBuilder() 
        var dateTime =dateTimeInput.inTimeZone(TimeZone.Local)

        var dayOfWeek = dateTime.dayOfWeek.toString()
        var strDayOfWeek = ""
        match (dayOfWeek) {
            case "Monday" => strDayOfWeek = "星期一"
            case "Tuesday" => strDayOfWeek = "星期二"
            case "Wednesday" => strDayOfWeek = "星期三"
            case "Thursday" => strDayOfWeek = "星期四"
            case "Friday" => strDayOfWeek = "星期五"
            case "Saturday" =>  strDayOfWeek = "星期六"
            case "Sunday" => strDayOfWeek = "星期天"
            case _ => strDayOfWeek = "错误"
        }
        var month = dateTime.monthValue.toString()
        var strMonth = ""
        match (month) {
            case "1" => strMonth = "一月"
            case "2" => strMonth = "二月"
            case "3" => strMonth = "三月"
            case "4" => strMonth = "四月"
            case "5" => strMonth = "五月"
            case "6" => strMonth = "六月"
            case "7" => strMonth = "七月"
            case "8" => strMonth = "八月"
            case "9" => strMonth = "九月"
            case "10" => strMonth = "十月"
            case "11" => strMonth = "十一月"
            case "12" => strMonth = "十二月"
            case _ => strMonth = "错误"
        }
        var otherTimeInfo = dateTime.format("dd HH:mm:ss +08:00 yyyy").toString()
        str.append(strDayOfWeek)
        str.append(" ")
        str.append(strMonth)
        str.append(" ")
        str.append(otherTimeInfo)
        return str.toString()
    }

    public static func formatDateTimeToEn(dateTimeInput:DateTime):String{
        var str = StringBuilder() 
        var dateTime =dateTimeInput.inTimeZone(TimeZone.Local)

        var dayOfWeek = dateTime.dayOfWeek.toString()
        var strDayOfWeek = ""
        match (dayOfWeek) {
            case "Monday" => strDayOfWeek = "Mon"
            case "Tuesday" => strDayOfWeek = "Tue"
            case "Wednesday" => strDayOfWeek = "Wed"
            case "Thursday" => strDayOfWeek = "Thu"
            case "Friday" => strDayOfWeek = "Fri"
            case "Saturday" =>  strDayOfWeek = "Sat"
            case "Sunday" => strDayOfWeek = "Sun"
            case _ => strDayOfWeek = "Error"
        }
        var month = dateTime.monthValue.toString()
        var strMonth = ""
        match (month) {
            case "1" => strMonth = "Jan"
            case "2" => strMonth = "Feb"
            case "3" => strMonth = "Mar"
            case "4" => strMonth = "Apr"
            case "5" => strMonth = "May"
            case "6" => strMonth = "Jun"
            case "7" => strMonth = "Jul"
            case "8" => strMonth = "Aug"
            case "9" => strMonth = "Sep"
            case "10" => strMonth = "Oct"
            case "11" => strMonth = "Nov"
            case "12" => strMonth = "Dec"
            case _ => strMonth = "Error"
        }
        var otherTimeInfo = dateTime.format("dd HH:mm:ss z yyyy").toString()
        str.append(strDayOfWeek)
        str.append(" ")
        str.append(strMonth)
        str.append(" ")
        str.append(otherTimeInfo)
        return str.toString().replace("UTC+08:00", "CST")
    }

    public static func bytes2StringByChartSet(bytes:Array<UInt8>,charset: Charset):String{
        var decoder = charset.newDecoder()
        return decoder.decode(bytes)
    }
    
    public static func timeTo24Hour(time:Int64):String{
        if(time < 10){
            return "0${time}"
        }
        return "${time}"
    }

    public static func formatFloat64Accuracy(scc: String,digits: Int64): String {
        if(let Some(v) <- scc.indexOf(".")){
            let str = scc[0..v]
            if (str.size >= 2) {
                return scc
            } else {
                return "0${str}"
            }
        }
        var src= ""
        for (i in 0..digits) {
            src += "0"
        }
        return "${scc}.${src}"
    }

    public static func decimalFormatInt32(scc: Int32,digits: Int64): String {
        var value = "${scc}"
        if (value.size >= digits) {
            return "${value}"
        } else {
            var datas = StringBuilder()
            for (_ in 0..(digits - value.size)){
                datas.append("0")
            }
            datas.append("${value}")
            return datas.toString()
        }
    }

    public static func hexadecimalFormat(value: Int32, digits: Int64): String {
        if (digits <= 0) {
            throw IllegalArgumentException("digits must be greater than 0.")
        }
        let tmps = value.format("#X")
        if (tmps.size-2 >= digits) {
            return tmps
        } else {
            let tmpslength = digits + 2
            let tmpsdatas = tmps.toArray()
            var src = Array<Byte>(tmpslength ,repeat:0)
            let lengths = tmpslength - tmps.size
            src[0] = tmpsdatas[0]
            src[1] = tmpsdatas[1]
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

    public static func addFilterElements(_filters:HashMap<Int32, String>):Unit{
        _filters.add(0, "Off")
        _filters.add(1, "Soft Focus")
        _filters.add(2, "Pop Art")
        _filters.add(3, "Pale & Light Color")
        _filters.add(4, "Light Tone")
        _filters.add(5, "Pin Hole")
        _filters.add(6, "Grainy Film")
        _filters.add(9, "Diorama")
        _filters.add(10, "Cross Process")
        _filters.add(12, "Fish Eye")
        _filters.add(13, "Drawing")
        _filters.add(14, "Gentle Sepia")
        _filters.add(15, "Pale & Light Color II")
        _filters.add(16, "Pop Art II")
        _filters.add(17, "Pin Hole II")
        _filters.add(18, "Pin Hole III")
        _filters.add(19, "Grainy Film II")
        _filters.add(20, "Dramatic Tone")
        _filters.add(21, "Punk")
        _filters.add(22, "Soft Focus 2")
        _filters.add(23, "Sparkle")
        _filters.add(24, "Watercolor")
        _filters.add(25, "Key Line")
        _filters.add(26, "Key Line II")
        _filters.add(27, "Miniature")
        _filters.add(28, "Reflection")
        _filters.add(29, "Fragmented")
        _filters.add(31, "Cross Process II")
        _filters.add(32, "Dramatic Tone II")
        _filters.add(33, "Watercolor I")
        _filters.add(34, "Watercolor II")
        _filters.add(35, "Diorama II")
        _filters.add(36, "Vintage")
        _filters.add(37, "Vintage II")
        _filters.add(38, "Vintage III")
        _filters.add(39, "Partial Color")
        _filters.add(40, "Partial Color II")
        _filters.add(41, "Partial Color III")
    }

    public static func arrayLengthGT16(length : Int64){
        return length > 16
    }

    public static func decimalToDegrees(input:Float64):String{
        if(input == 0.0){
            return "0"
        }
        return decimalFormatMath(input,"0.##").trimEnd("0").trimEnd(".")
    }

}
public class DisposalMethod {

    public static let NOT_SPECIFIED = DisposalMethod("NOT_SPECIFIED", 0)

    public static let DO_NOT_DISPOSE = DisposalMethod("DO_NOT_DISPOSE", 1)

    public static let RESTORE_TO_BACKGROUND_COLOR = DisposalMethod("RESTORE_TO_BACKGROUND_COLOR", 2)

    public static let RESTORE_TO_PREVIOUS = DisposalMethod("RESTORE_TO_PREVIOUS", 3)

    public static let TO_BE_DEFINED = DisposalMethod("TO_BE_DEFINED", 4)

    public static let INVALID = DisposalMethod("INVALID", 5)

    private var _enum_name: String

    private var _enum_ordinal: Int32

    private init(_enum_name: String, _enum_ordinal: Int32) {
        this._enum_name = _enum_name
        this._enum_ordinal = _enum_ordinal
    }

    public static func typeOf(value: Int32): DisposalMethod {
        match (value) {
            case 0 => return NOT_SPECIFIED
            case 1 => return DO_NOT_DISPOSE
            case 2 => return RESTORE_TO_BACKGROUND_COLOR
            case 3 => return RESTORE_TO_PREVIOUS
            case 4 | 5 | 6 | 7 => return TO_BE_DEFINED
            case _ => return INVALID
        }
    }

    public func toString(): String {
        if (refEq(this,DO_NOT_DISPOSE)) {
            return "Don\'t Dispose"
        } else if (refEq(this,INVALID)) {
            return "Invalid value"
        } else if (refEq(this,NOT_SPECIFIED)) {
            return "Not Specified"
        } else if (refEq(this,RESTORE_TO_BACKGROUND_COLOR)) {
            return "Restore to Background Color"
        } else if (refEq(this,RESTORE_TO_PREVIOUS)) {
            return "Restore to Previous"
        } else if (refEq(this,TO_BE_DEFINED)) {
            return "To Be Defined"
        } else {
            return "Unimplemented DisposalMethod type"
        }
    }
}