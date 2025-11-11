/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata

import metadata_extractor4cj.lang.*
import metadata_extractor4cj.tools.OtherUtil 
import metadata_extractor4cj.tools.DisposalMethod
import std.collection.*
import std.time.*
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

    public open func setStringValue(tagType:Int32, value:StringValue): Unit {
         setObject(tagType, value);
    }

    public open func setString(tagType:Int32, value:String): Unit {
        setObject(tagType, value);
    }

    public open func setStringArray(tagType:Int32, strings:Array<String>): Unit {
        setObjectArray(tagType, strings);
    }

    public open func setStringValueArray(tagType:Int32, strings:Array<StringValue>): Unit {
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

    public open func setObjectArray<T>(tagType:Int32, array:Array<T>): Unit {
        setObject(tagType,array)
    }

    public open func getInt(tagType:Int32):?Int32 {
        var obj = getInteger(tagType)
        if(let Some(v) <- obj ){
            return v as Int32
        }else{
            if(getObject(tagType) is Unit){
                throw MetadataException("Tag '${getTagName(tagType)}' has not been set -- check using containsTag() first")
            }else{
                throw MetadataException("tag '${tagType}' cannot be converted to a Int32.  It is of type  .")
            }
        }
        
    }
 
    public open func getInteger(tagType:Int32):?Int32{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(value) <- (obj as Int64)){
            return Int32(value)
        }
        if(let Some(value) <- (obj as Int32)){
            return value
        }
        if(let Some(objStr) <- (obj as String)){
            return Int32.parse(objStr)
        }
        if(let Some(objStr) <- (obj as StringValue)){
            return Int32.parse(objStr.toString())
        }
        if(let Some(rationals) <- (obj as Array<Rational>)){
            if(rationals.size == 1){
                return rationals[0].intValue()
            }
        }
        if(let Some(bytes) <- (obj as Array<Byte>)){
            if(bytes.size == 1){
                return Int32(bytes[0])
            }
        }
        if(let Some(ints) <- (obj as Array<Int32>)){
            if(ints.size == 1){
                return ints[0]
            }
        }
        if(let Some(ints) <- (obj as Array<Int64>)){
            if(ints.size == 1){
                return Int32(ints[0])
            }
        }
        return None
    }

    public open func getStringArray(tagType:Int32):?Array<String>{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        var result:Array<String> = Array<String>()
        if(let Some(ints) <- (obj as  Array<String>)){
            return ints
        }
        if(let Some(stringValue) <- (obj as StringValue)){
            return [stringValue.toString()]
        }
        if(let Some(stringValues) <- (obj as Array<StringValue>)){
            for(i in 0..stringValues.size){
                result[i] = stringValues[i].toString()
            }
            return result
        }
        if(let Some(ints) <- (obj as Array<Int64>)){
            for(i in 0..ints.size){
                result[i] = ints[i].toString()
            }
            return result

        }        
        if(let Some(bytes) <- (obj as Array<Byte>)){
            for(i in 0..bytes.size){
                result[i] = bytes[i].toString()
            }
            return result
        }
        if(let Some(rationals) <- (obj as Array<Rational>)){
            for(i in 0..rationals.size){
                result[i] = rationals[i].toString()
            }
            return result
        }
        return None
    }

    public open func getStringValueArray(tagType:Int32):?Array<StringValue>{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(ints) <- (obj as  Array<StringValue>)){
            return ints
        }
        if(let Some(str) <- (obj as  StringValue)){
            return [str]
        }
        return None
    }

    public open func getIntArray(tagType:Int32):?Array<Int32>{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(ints) <- (obj as  Array<Int32>)){
            return ints
        }
        if(let Some(rationals) <- (obj as  Array<Rational>)){
            var arr:Array<Int32> = Array<Int32>(rationals.size,repeat:0)
            for(i in 0..rationals.size){
                arr[i] = rationals[i].intValue()
            }
            return arr
        }
        if(let Some(str) <- (obj as Array<Byte>)){
            var arr:Array<Int32> = Array<Int32>(str.size,repeat:0)
            for(i in 0..(str.size)){
                arr[i] = Int32(str[i])
            }
            return arr
        }
        if(let Some(str) <- (obj as Array<Int16>)){
            var arr:Array<Int32> = Array<Int32>(str.size,repeat:0)
            for(i in 0..(str.size)){
                arr[i] = Int32(str[i])
            }
            return arr
        }
        if(let Some(str) <- (obj as String)){
            var arr:Array<Int32> = Array<Int32>(str.size,repeat:0)
            for(i in 0..(str.size)){
                arr[i] = Int32(str[i])
            }
            return arr
        }
        if(let Some(str) <- (obj as Int32)){
            return [str]
        }
        return None
    }

    public open func getByteArray(tagType:Int32):?Array<UInt8>{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(stringValue) <- (obj as StringValue)){
            var bytes = stringValue.getBytes()
            return bytes
        }
        if(let Some(rationals) <- (obj as  Array<Rational>)){
            var arr = Array<UInt8>(rationals.size,repeat:0)
            for(i in 0..rationals.size){
                arr[i] = UInt8(rationals[i].intValue())
            }
            return arr
        }
        if(let Some(ints) <- (obj as  Array<UInt8>)){
            return ints   
        }
        if(let Some(ints) <- (obj as  Array<Int16>)){
            var arr = Array<UInt8>(ints.size,repeat:0)
            for(i in 0..ints.size){
                arr[i] = UInt8(ints[i])
            }
            return arr   
        }
        if(let Some(ints) <- (obj as  Array<Int32>)){
            var arr = Array<UInt8>(ints.size,repeat:0)
            for(i in 0..ints.size){
                arr[i] = UInt8(ints[i])
            }
            return arr
        }
        if(let Some(ints) <- (obj as  Array<Int64>)){
            var arr = Array<UInt8>(ints.size,repeat:0)
            for(i in 0..ints.size){
                arr[i] = UInt8(ints[i])
            }
            return arr
        }
        if(let Some(str) <- (obj as  String)){
            var bytes = str.toArray()
            return bytes
        }
        if(let Some(str) <- (obj as Int32)){
            var bytes = UInt8(str)
            return [bytes]
        }
        return None
    }

    public open func getDouble(tagType:Int32) : ?Float64{
        if(let  Some(obj) <- getDoubleObject(tagType)){
            return obj
        }else{
            if(getObject(tagType) is Unit){
                throw MetadataException("Tag '${getTagName(tagType)}' has not been set -- check using containsTag() first")
            }else{
                throw MetadataException("tag '${tagType}' cannot be converted to a Float64.  It is of type  .")
            }
        }  
    }    
    
    public open func getDoubleObject(tagType:Int32) : ?Float64{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(value) <- (obj as String)){
            return Float64.parse(value)
        }        
        if(let Some(value) <- (obj as StringValue)){
            return Float64.parse(value.toString())
        }
        if(let Some(value) <- (obj as Int32)){
            return Float64((obj as Int32).getOrThrow())
        }
        if(let Some(value) <- (obj as Int64)){
            return Float64((obj as Int64).getOrThrow())
        }
        if(let Some(value) <- (obj as Float32)){
            return Float64((obj as Float32).getOrThrow())
        }
        if(let Some(value) <- (obj as Float64)){
            return obj as Float64
        }
        return None
    }

    public open func getFloat(tagType:Int32) : ?Float32{
        if(let  Some(obj) <- getFloatObject(tagType)){
            return obj
        }else{
            if(getObject(tagType) is Unit){
                throw MetadataException("Tag '${getTagName(tagType)}' has not been set -- check using containsTag() first")
            }else{
                throw MetadataException("tag '${tagType}' cannot be converted to a Float32.  It is of type  .")
            }
        }
    }

    public open func getFloatObject(tagType:Int32) : ?Float32{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(value) <- (obj as String)){
            return Float32.parse(value)
        }        
        if(let Some(value) <- (obj as StringValue)){
            return Float32.parse(value.toString())
        }
        if(let Some(value) <- (obj as Int32)){
            return Float32((obj as Int32).getOrThrow())
        }
        if(let Some(value) <- (obj as Int64)){
            return Float32((obj as Int64).getOrThrow())
        }
        if(let Some(value) <- (obj as Float64)){
            return Float32((obj as Float64).getOrThrow())
        }
        if(let Some(value) <- (obj as Float32)){
            return obj as Float32
        }
        if(let Some(value) <- (obj as Rational)){
            return value.floatValue()
        }
        return None
    }

    public open func getLong(tagType:Int32) : ?Int64{
        if(let  Some(obj) <- getLongObject(tagType)){
            return obj
        }else{
            if(getObject(tagType) is Unit){
                throw MetadataException("Tag '${getTagName(tagType)}' has not been set -- check using containsTag() first")
            }else{
                throw MetadataException("tag '${tagType}' cannot be converted to a Int64.  It is of type  .")
            }
        }
    }

    public open func getLongObject(tagType:Int32) : ?Int64{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(value) <- (obj as Int32)){
            return Int64(value)
        }
        if(let Some(value) <- (obj as Int64)){
            return value
        }
        return None
    }

    public open func getBoolean(tagType:Int32):?Bool{
        if(let  Some(obj) <- getBooleanObject(tagType)){
            return obj
        }else{
            if(getObject(tagType) is Unit){
                throw MetadataException("Tag '${getTagName(tagType)}' has not been set -- check using containsTag() first")
            }else{
                throw MetadataException("tag '${tagType}' cannot be converted to a boolean.")
            }
        }
    }

    public open func getBooleanObject(tagType:Int32):?Bool{
        var obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if(let Some(value) <- (obj as Bool)){
            return value
        }
        if(let Some(value) <- (obj as String)){
            return Bool.parse(value)
        }        
        if(let Some(value) <- (obj as StringValue)){
            return Bool.parse(value.toString())
        }
        if(let Some(value) <- (obj as Int32)){
            return (value != 0)
        }
        if(let Some(value) <- (obj as Int64)){
            return (value != 0)
        }
        if(let Some(value) <- (obj as Float64)){
            return (value != 0.00)
        }
        if(let Some(value) <- (obj as Float32)){
            return (value != 0.0)
        }
        return None
    }

    public open func getDate(tagType:Int32):?DateTime{
        return getDate(tagType,"",TimeZone.UTC)
    }

    public open func getDate(tagType:Int32,timezone:TimeZone):?DateTime{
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
    public func getDate(tagType: Int32, subsecond: ?String, timeZone: ?TimeZone): ?DateTime {
        let obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        if (let Some(value) <- (obj as DateTime)) {
            return value
        }
        var date: ?DateTime = None
        var subsecondFromdateString: String = ""
        var dateString: String = ""
        if(let Some(value) <- (obj as String)){
            dateString = value
        }
        if(let Some(value) <- (obj as StringValue)){
            dateString = value.toString()
        }
        let datePatterns: Array<String> = ["yyyy:MM:dd HH:mm:ss", "yyyy:MM:dd HH:mm", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-dd HH:mm", "yyyy.MM.dd HH:mm:ss", "yyyy.MM.dd HH:mm", "yyyy-MM-dd\'T\'HH:mm:ss", "yyyy-MM-dd\'T\'HH:mm", "yyyy-MM-dd", "yyyy-MM", "yyyyMMdd", "yyyy"]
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
        return date
    }

    public open func getRational(tagType:Int32):?Rational{
        var o = getObject(tagType)
        match(o){
            case _:Unit => return None
            case rational:Rational => return rational
            case number:Int32  
                => return Rational(Int64(number),1)
            case number:Int64 
                => return Rational(number,1)
            case _ => return None
        }
        return None
    }

    public open func getRationalArray(tagType:Int32):?Array<Rational>{ 
        return (getObject(tagType) as Array<Rational>)
    }

    public open func getString(tagType:Int32):?String{
        var o = getObject(tagType)
        if(o is Unit){
            return None
        }

        if(o is Rational){
            return (o as Rational).getOrThrow().toSimpleString(true)
        }
        
        var string = StringBuilder()
        if (let Some(obj) <- (o as Array<Int32>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(Int32(obj[i]))
            }
        } else if (let Some(obj) <- (o as Array<Int16>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(Int16(obj[i]))
            }
        } else if (let Some(obj) <- (o as Array<Int64>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(Int64(obj[i]))
            }
        } else if (let Some(obj) <- (o as Array<Float32>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                var s = OtherUtil.decimalFormat(Float64(obj[i]), _floatFormatPattern)
                if(s == "-0"){
                    s = "0"
                }
                string.append(s.trimEnd('0'))
            }
        } else if (let Some(obj) <- (o as Array<Float64>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                var s = OtherUtil.decimalFormat(Float64(obj[i]), _floatFormatPattern)
                if(s == "-0"){
                    s = "0"
                }
                string.append(s.trimEnd('0'))
            }
        } else if (let Some(obj) <- (o as Array<UInt8>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(UInt8(Int64(obj[i]) & 0xFF))
            }
        } else if (let Some(obj) <- (o as Array<StringValue>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(obj[i].toString())
            }
        } else if (let Some(obj) <- (o as Array<String>)) {
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(obj[i].toString())
            }
        } else if (let Some(obj) <- (o as Array<Rational>)){
            if(OtherUtil.arrayLengthGT16(obj.size)){
                return "[${obj.size} values]"
            }
            for (i in 0..obj.size) {
                if (i != 0) {
                    string.append(r' ')
                }
                string.append(obj[i].toString())
            }
        }else {
            //println("Unexpected array component type: ")
        }

        if(let Some(obj) <- (o as Float64)){
            return OtherUtil.decimalFormat(obj,_floatFormatPattern)
        }
        if(let Some(obj) <- (o as Float32)){
            return OtherUtil.decimalFormat(Float64(obj),_floatFormatPattern)
        }
        if(let Some(obj) <- (o as Int32)){
            return obj.toString()
        }
        if(let Some(obj) <- (o as Int64)){
            return obj.toString()
        }
        if(let Some(obj) <- (o as Bool)){
            return obj.toString()
        }
        if(let Some(obj) <- (o as DisposalMethod)){
            return obj.toString()
        }
        if(let Some(obj) <- (o as String)){
            return obj
        }
        if(let Some(obj) <- (o as StringValue)){
            return obj.toString()
        }
        if(let Some(obj) <- (o as DateTime)){
            return OtherUtil.formatDateTimeToEn(obj)
        }
        return string.toString()
    }

    public open func getString(tagType:Int32,chartset:String):?String{
        if(let Some(bytes) <- getByteArray(tagType)){
            return OtherUtil.bytes2StringByChartSet(bytes, Charsets.forName(chartset).getOrThrow())
        }
        return None

    }

    public open func getStringValue(tagType:Int32):?StringValue{
        return (getObject(tagType) as StringValue)
    }

    public func getObject(tagType:Int32):Any{
        var value = _tagMap.get(tagType)
        if(let Some(v) <- value){
            return v
        }
        return ()
    }

    public open func getTagName(tagType: Int32): String {
        var nameMap = getTagNameMap();
        if(nameMap.contains(tagType)){
            return nameMap.get(tagType).getOrThrow();
        }
        let tagTypeHex = tagType.format("#x")
        var zero :StringBuilder = StringBuilder()
        var tagTypeHexSize = tagTypeHex.size
        while (tagTypeHexSize < 6){
            zero.append("0")
            tagTypeHexSize++
        }
        return "Unknown tag (${tagTypeHex[0..2]}${zero.toString()}${tagTypeHex[2..]})"
    }
    
    public open func hasTagName(tagType: Int32): Bool{
        return this.getTagNameMap().contains(tagType);
    }

    public func getDescription(tagType:Int32):?String{
        if(let Some(v) <- _descriptor){
            return v.getDescription(tagType)   
        }
        return None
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