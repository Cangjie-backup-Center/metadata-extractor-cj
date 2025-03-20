/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.tools
import std.math.*
import std.collection.*
import std.time.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*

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
        var otherTimeInfo = dateTime.format("dd HH:mm:ss Z YYYY").toString()
        str.append(strDayOfWeek)
        str.append(" ")
        str.append(strMonth)
        str.append(" ")
        str.append(otherTimeInfo)
        return str.toString()
    }

    public static func bytes2StringByChartSet(bytes:Array<UInt8>,charset: Charset):String{
        var decoder = charset.newDecoder()
        return decoder.decode(bytes)
    }
}