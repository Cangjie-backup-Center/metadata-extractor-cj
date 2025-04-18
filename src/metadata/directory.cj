/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata

import metadata_extractor4cj.lang.*
import metadata_extractor4cj.tools.OtherUtil 
import metadata_extractor4cj.tools.DisposalMethod
import std.collection.*
import std.time.*
import encoding.hex.*
import std.convert.*
import std.regex.*
import charset4cj.charset.*


public abstract class Directory{

    private static let _floatFormatPattern:String = "0.###";

    protected let _tagMap:Map<Int32, Any> = HashMap<Int32, Any>();

    protected let  _definedTagList:ArrayList<Tag> = ArrayList<Tag>();

    protected  var _descriptor: ?ITagDescriptor = None

    private var _parent: ?Directory = None

    private var _errorList:ArrayList<String> = ArrayList<String>();


    public init(){}

    public open func getName(): String 

    protected func getTagNameMap(): HashMap<Int32, String>

    public func getClassName():String 

    public open func isEmpty(): Bool{
        return _errorList.isEmpty() && _definedTagList.isEmpty();
    }

    public open func containsTag(tagType: Int32): Bool {
        return _tagMap.contains(tagType);
    }

    public open func getTags():ArrayList<Tag>{
        return _definedTagList;
    }

    public open func getTagCount():Int32{
        return Int32(_definedTagList.size);
    }

    public func setDescriptor<T>(descriptor:TagDescriptor<T>): Unit {
        _descriptor = descriptor
    }

    public open func addError(message:String): Unit {
        _errorList.add(message);
    }

    public open func hasErrors(): Bool{
        return !_errorList.isEmpty();
    }

    public open func getErrors():ArrayList<String>{
        return _errorList;
    }

    public open func getErrorCount():Int64{
        return _errorList.size;
    }

    public open func getParent():?Directory{
        return _parent;
    }

    public open func setParent(parent:Directory): Unit {
        _parent = parent;
    }

    public open func setInt(tagType:Int32, value:Int32): Unit {
        setObject(tagType, value);
    }

    public open func setIntArray(tagType:Int32, ints:Array<Int32>): Unit {
        setObjectArray(tagType, ints);
    }

    public open func setFloat(tagType:Int32, value:Float32): Unit {
        setObject(tagType, value);
    }

    public open func setFloatArray(tagType:Int32, floats:Array<Float32>): Unit {
        setObjectArray(tagType, floats);
    }

    public open func setDouble(tagType:Int32, value:Float64): Unit {
        setObject(tagType, value);
    }
    public open func setDoubleArray(tagType:Int32, doubles:Array<Float64>): Unit {
        setObjectArray(tagType, doubles);
    }

    public open func setStringValue(tagType:Int32, value:StringValue){
         setObject(tagType, value);
    }

    public open func setString(tagType:Int32, value:String): Unit {
        setObject(tagType, value);
    }

    public open func setStringArray(tagType:Int32, strings:Array<String>): Unit {
        setObjectArray(tagType, strings);
    }

    public open func setStringValueArray(tagType:Int32, strings:ArrayList<StringValue>): Unit {
        setObjectArray(tagType, strings);
    }

    public open func setBoolean(tagType:Int32, value:Bool): Unit {
        setObject(tagType, value);
    }

    public open func setLong(tagType:Int32, value:Int64): Unit {
        setObject(tagType, value);
    }

    public open func setDate(tagType:Int32, value:DateTime): Unit {
        setObject(tagType, value);
    }

    public open func setRational(tagType:Int32, value:Rational): Unit {
        setObject(tagType, value);
    }

    public open func setRationalArray(tagType:Int32, rationals:Array<Rational>): Unit {
        setObjectArray(tagType, rationals);
    }

    public open func setByteArray(tagType:Int32, bytes:Array<Byte>): Unit {
        setObjectArray(tagType, bytes);
    }

    public open func setObject(tagType:Int32,value:Any): Unit{
        if(Some(value).isNone()){
            throw Exception("cannot set null value")
        }
        if(!_tagMap.contains(tagType)){
            _definedTagList.add(Tag(tagType, this));
        }
        _tagMap.add(tagType, value);
    }

    public func setObjectArray<T>(tagType:Int32, array:Array<T>): Unit {
        setObject(tagType,array)
    }

    public open func getInt(tagType:Int32):Int32 {
        return getInteger(tagType)
    }
 
    public open func getInteger(tagType:Int32):Int32{
        var obj = getObject(tagType)
        if(obj is Int32){
            return (obj as Int32).getOrThrow()
        }
        if(obj is String || obj is StringValue){
            var objStr = (obj as String).getOrThrow()
            try{
                return Int32.parse(objStr)
            }catch(e:Exception){
                throw MetadataException("${objStr} cannot be converted to int")
            }
        }
        if(obj is Array<Rational>){
            var rationals = (obj as Array<Rational>).getOrThrow()
            if(rationals.size == 1){
                return rationals[0].intValue()
            }

        }
        if(obj is Array<Byte>){
            var bytes = (obj as Array<Byte>).getOrThrow()
            if(bytes.size == 1){
                return Int32(bytes[0])
            }
        }
        if(obj is Array<Int32>){
            var ints = (obj as Array<Int32>).getOrThrow()
            if(ints.size == 1){
                return ints[0]
            }
        }
        if(obj is Array<Int32>){
            var ints = (obj as Array<Int32>).getOrThrow()
            if(ints.size == 1){
                return Int32(ints[0])
            }
        }
        return 0
    }

    public open func getStringArray(tagType:Int32):Array<String>{
        var obj = getObject(tagType)
        var result:Array<String> = Array<String>()
        if(obj is Array<String>){
            return (obj as Array<String>).getOrThrow()
        }
        if(obj is StringValue){
            var stringValue = (obj as StringValue).getOrThrow()
            return [stringValue.toString()]
        }
        if(obj is Array<StringValue>){
            var stringValues = (obj as Array<StringValue>).getOrThrow()
            for(i in 0..stringValues.size){
                result[i] = stringValues[i].toString()
            }
            return result
        }
        if(obj is Array<Int64>){
            var ints = (obj as Array<Int64>).getOrThrow()
            for(i in 0..ints.size){
                result[i] = ints[i].toString()
            }
            return result

        }        
        if(obj is Array<Byte>){
            var bytes = (obj as Array<Byte>).getOrThrow()
            for(i in 0..bytes.size){
                result[i] = bytes[i].toString()
            }
            return result
        }
        if(obj is Array<Rational>){
            var rationals = (obj as Array<Rational>).getOrThrow()
            for(i in 0..rationals.size){
                result[i] = rationals[i].toString()
            }
            return result
        }
        return result
    }

    public open func getStringValueArray(tagType:Int32):Array<StringValue>{
        var obj = getObject(tagType)
        if(obj is Array<StringValue>){
            return (obj as Array<StringValue>).getOrThrow()
        }
        if(obj is StringValue){
            return [(obj as StringValue).getOrThrow()]
        }
        return []
    }

    public open func getIntArray(tagType:Int32):Array<Int32>{
        var arr = Array<Int32>()
        var obj = getObject(tagType)
        if(obj is Array<Int32>){
            return (obj as Array<Int32>).getOrThrow()
        }
        if(obj is Array<Rational>){
            var rationals = (obj as Array<Rational>).getOrThrow()
            for(i in 0..rationals.size){
                arr[i] = rationals[i].intValue()
            }
            return arr
        }
        if(obj is Array<Int32>){
            var ints = (obj as Array<Int32>).getOrThrow()
            for(i in 0..ints.size){
                arr[i] = Int32(ints[i])
            }
            return arr
        }
        if(obj is Array<Byte>){
            var str = (obj as Array<Byte>).getOrThrow()
            for(i in 0..str.size){
                arr[i] = Int32(str[i])
            }
            return arr
        }

        return arr
    }

    public open func getByteArray(tagType:Int32):Array<UInt8>{
        var arr = Array<UInt8>()
        var obj = getObject(tagType)
        if(obj is StringValue){
            var stringValue = (obj as StringValue).getOrThrow()
            var bytes = stringValue.getBytes()
            return bytes
        }
        if(obj is Array<Rational>){
            var rationals = (obj as Array<Rational>).getOrThrow()
            for(i in 0..rationals.size){
                arr[i] = UInt8(rationals[i].intValue())
            }
            return arr
        }
        if(obj is Array<UInt8>){
            return (obj as Array<UInt8>).getOrThrow()   
        }
        if(obj is Array<Int32>){
            var ints = (obj as Array<Int32>).getOrThrow()
            for(i in 0..ints.size){
                arr[i] = UInt8(ints[i])
            }
            return arr
        }
        if(obj is Array<Int64>){
            var ints = (obj as Array<Int32>).getOrThrow()
            for(i in 0..ints.size){
                arr[i] = UInt8(ints[i])
            }
            return arr
        }
        if(obj is String){
            var bytes = (obj as String).getOrThrow().toArray()
            return bytes
        }
        return arr
    }

    public open func getDouble(tagType:Int32) : Float64{
        var obj = getObject(tagType)
        if(obj is Float64){
            return (obj as Float64).getOrThrow()
        }else{

            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("tag ${getTagName(tagType)} cannot be converted to a Float64.  It is of type  .")
    }    
    
    public open func getDoubleObject(tagType:Int32) : Float64{
        var obj = getObject(tagType)
        if(obj is String || obj is StringValue){
            return Float64.parse((obj as String).getOrThrow())
        }

        return 0.0
    }

    public open func getFloat(tagType:Int32) : Float32{
        var obj = getObject(tagType)
        if(obj is Float32){
            return (obj as Float32).getOrThrow()
        }else{
            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("tag ${getTagName(tagType)} cannot be converted to a Float32.  It is of type  .")
    }

    public open func getFloatObject(tagType:Int32) : Float32{
        var obj = getObject(tagType)
        if(obj is String || obj is StringValue){
            return Float32.parse((obj as String).getOrThrow())
        }

        return 0.0
    }

    public open func getLong(tagType:Int32) : Int64{
        var obj = getLongObject(tagType)
        if(obj != 0){
            return obj
        }else{
            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("tag ${getTagName(tagType)} cannot be converted to a long.  It is of type  .")
    }

    public open func getLongObject(tagType:Int32) : Int64{
        var obj = getObject(tagType)
        if(obj is Int32){
            return Int64((obj as Int32).getOrThrow())
        }
        if(obj is Int64){
            return (obj as Int64).getOrThrow()
        }
        return 0
    }

    public open func getBoolean(tagType:Int32):Bool{
        return getBooleanObject(tagType)
    }

    public open func getBooleanObject(tagType:Int32):Bool{
        var obj = getObject(tagType)
        if(obj is Bool){
            return (obj as Bool).getOrThrow()
        }
        if(obj is String || obj is StringValue){
            return Bool.parse((obj as String).getOrThrow())
        }
        throw MetadataException("tag ${getTagName(tagType)} cannot be converted to a boolean.")
    }

    public open func getDate(tagType:Int32):DateTime{
        return getDate(tagType,"",TimeZone.UTC)
    }

    public open func getDate(tagType:Int32,timezone:TimeZone):DateTime{
        return getDate(tagType,"",timezone)
    }

    /**
     * Returns the specified tag's value as a java.util.Date.  If the value is unset or cannot be converted, <code>null</code> is returned.
     * <p>
     * If the underlying value is a {@link String}, then attempts will be made to parse the string as though it is in
     * the {@link TimeZone} represented by the {@code timeZone} parameter (if it is non-null).  Note that this parameter
     * is only considered if the underlying value is a string and it has no time zone information, otherwise it has no effect.
     * In addition, the {@code subsecond} parameter, which specifies the number of digits after the decimal point in the seconds,
     * is set to the returned Date. This parameter is only considered if the underlying value is a string and is has
     * no subsecond information, otherwise it has no effect.
     *
     * @param tagType the tag identifier
     * @param subsecond the subsecond value for the Date
     * @param timeZone the time zone to use
     * @return a Date representing the time value
     */
    public func getDate(tagType: Int32, subsecond: ?String, timeZone: ?TimeZone): DateTime {
        let o = getObject(tagType)
        if (o is DateTime) {
            return (o as DateTime).getOrThrow()
        }
        var date: ?DateTime = None
        var subsecondFromdateString: String = ""
        if (o is String|| o is StringValue) {
            let datePatterns: Array<String> = ["yyyy:MM:dd HH:mm:ss", "yyyy:MM:dd HH:mm", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-dd HH:mm", "yyyy.MM.dd HH:mm:ss", "yyyy.MM.dd HH:mm", "yyyy-MM-dd\'T\'HH:mm:ss", "yyyy-MM-dd\'T\'HH:mm", "yyyy-MM-dd", "yyyy-MM", "yyyyMMdd", "yyyy"]
            var dateString: String = (o as String).getOrThrow()

            let subsecondPattern = "(\\.\\d+)"
            let subsecondMatcher = Regex(subsecondPattern)
            match (subsecondMatcher.find(dateString)) {
                case Some(v) =>
                    let matchArray = v.matchString().split(".")
                    dateString = dateString.replace(v.matchString(), "")
                    subsecondFromdateString = matchArray[1]
                case None => println("no match")
            }

            let timeZonePattern = "(Z|[+-]\\d{1,2}:\\d{2}|[+-]\\d{1,2}|[+-]\\d{4}|\\s+[A-Z]{3,4})$"
            let timeZoneMatcher = Regex(timeZonePattern)
            match (timeZoneMatcher.find(dateString)) {
                case Some(v) =>
                    dateString = dateString.replace(v.matchString(),"")
                case None => println("no match")
            }

            for (datePattern in datePatterns) {
                try {
                    var tmpDate = DateTime.parse(dateString, datePattern)
                    if(let Some(v) <- timeZone){
                        date = tmpDate.inTimeZone(v)
                    }else{
                        date = tmpDate.inUTC()
                    }
                    break
                } catch (ex: TimeParseException) {
                    println("TimeParseException")
                }
            }
        }

        if (let Some(v) <- subsecond) {
            try {
                var millisecond = Int64(Float64.parse(".${v}") * 1000.0)
                if(subsecondFromdateString != ""){
                    millisecond = Int64(Float64.parse(".${subsecondFromdateString}") * 1000.0)
                }
                if (millisecond >= 0 && millisecond < 1000) {
                    var tmpDateTime = date.getOrThrow().addNanoseconds(millisecond * 1000000000000)
                    return tmpDateTime
                }
            } catch (e: TimeParseException) {
                print("TimeParseException")
            }
        }
        return date.getOrThrow()
    }

    public open func getRational(tagType:Int32):Rational{
        var obj = getObject(tagType)
        if(obj is Rational){
            return (obj as Rational).getOrThrow()
        }

        return Option<Rational>.None.getOrThrow()
    }

    public open func getRationalArray(tagType:Int32):Array<Rational>{ 
        var arr = Array<Rational>()
        var obj = getObject(tagType)
        if(obj is Array<Rational>){
            return (obj as Array<Rational>).getOrThrow()
        }
        return arr
    }

    public open func getString(tagType:Int32):String{
        var o = getObject(tagType)
        if(o is Rational){
            return (o as Rational).getOrThrow().toSimpleString(true)
        }
        
        var string = StringBuilder()
        if (o is Array<Int32>) {
                var obj = (o as Array<Int32>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int32(obj[i]))
                }
        } else if (o is Array<Int16>) {
                var obj = (o as Array<Int16>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int16(obj[i]))
                }
        } else if (o is Array<Int64>) {
                var obj = (o as Array<Int64>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int64(obj[i]))
                }
        } else if (o is Array<Float32>) {
                var obj = (o as Array<Float32>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    var s = OtherUtil.decimalFormat(Float64(obj[i]), _floatFormatPattern)
                    if(s == "-0"){
                        s = "0"
                    }
                    string.append(s)
                }
        } else if (o is Array<Float64>) {
                var obj = (o as Array<Float64>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    var s = OtherUtil.decimalFormat(Float64(obj[i]), _floatFormatPattern)
                    if(s == "-0"){
                        s = "0"
                    }
                    string.append(s)
                }
        } else if (o is Array<UInt8>) {
                var obj = (o as Array<UInt8>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(UInt8(Int64(obj[i]) & 0xFF))
                }
        } else {
            // println("Unexpected array component type: ")
        }

        if(o is Float64){
            return OtherUtil.decimalFormat((o as Float64).getOrThrow(),_floatFormatPattern)
        }
        if(o is Float32){
            return OtherUtil.decimalFormat(Float64((o as Float32).getOrThrow()),_floatFormatPattern)
        }
        if(o is Int32){
            return (o as Int32).getOrThrow().toString()
        }
        if(o is Int64){
            return (o as Int64).getOrThrow().toString()
        }
        if(o is Bool){
            return (o as Bool).getOrThrow().toString()
        }
        if(o is DisposalMethod){
            return (o as DisposalMethod).getOrThrow().toString()
        }
        if(o is String){
            return (o as String).getOrThrow()
        }
        if(o is StringValue){
            return (o as StringValue).getOrThrow().toString()
        }
        if(o is DateTime){
            return OtherUtil.formatDateTimeToEn((o as DateTime).getOrThrow())
        }
        return string.toString()
    }

    public open func getString(tagType:Int32,chartset:String):String{
        var bytes = getByteArray(tagType)
        return OtherUtil.bytes2StringByChartSet(bytes, Charsets.forName(chartset).getOrThrow())
    }

    public open func getStringValue(tagType:Int32):StringValue{
        var obj = getObject(tagType)
        if(obj is StringValue){
            return (obj as StringValue).getOrThrow()
        }
        return Option<StringValue>.None.getOrThrow()
    }

    public func getObject(tagType:Int32):Any{
        var value = _tagMap.get(tagType)
        if(let Some(v) <- value){
            return v
        }
        throw  MetadataException("tag type not found: ${tagType}")
    }

    public open func getTagName(tagType: Int32): String {
        var nameMap = getTagNameMap();
        if(nameMap.contains(tagType)){
            return nameMap.get(tagType).getOrThrow();
        }
        let tmps = tagType.format("#x").toArray()
        let src = Array<Byte>(6,repeat:0)
        var datss: String
        if (tmps.size < 6) {
            src[0] = tmps[0]
            src[1] = tmps[1]
            let lengths = 6 - tmps.size
            for (i in 2..(lengths + 2)) {
                src[i] = "0".toArray()[0]
            }
            for (i in (lengths + 2)..6) {
                src[i] = tmps[i-lengths]
            }
            datss = unsafe {String.fromUtf8Unchecked(src)}
        } else {
            datss = tagType.format("#x")
        } 
        return "Unknown tag (${datss})"
    }
    
    public open func hasTagName(tagType: Int32): Bool{
        return this.getTagNameMap().contains(tagType);
    }

    public func getDescription(tagType:Int32):String{
        if(let Some(v) <- _descriptor){
            return v.getDescription(tagType)   
        }
        throw  MetadataException("Descriptor is None")
    }

    public open func toString(): String {
        var tag: String
        var size = _tagMap.size
        if(size == 1){
            tag = "tag"
        } else {
            tag = "tags"
        }
        return "${getName()} Directory (${size} ${tag})"
    }
}