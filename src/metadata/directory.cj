/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata

import metadata_extractor4cj.lang.*
import metadata_extractor4cj.tools.OtherUtil
import std.collection.*
import std.time.*
import encoding.hex.*
import std.convert.*
import std.reflect.*


public abstract class Directory{

    private static let _floatFormatPattern:String = "0.###";

    protected let _tagMap:Map<Int32, Any> = HashMap<Int32, Any>();

    protected let  _definedTagList:ArrayList<Tag> = ArrayList<Tag>();

    protected  var _descriptor: ITagDescriptor = unsafe{zeroValue<ITagDescriptor>();}

    private var _parent:Directory = unsafe{zeroValue<Directory>();}

    private var _errorList:ArrayList<String> = ArrayList<String>();


    public init(){}

    public open func getName(): String 

    protected func getTagNameMap(): HashMap<Int32, String> 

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
        if (Some(descriptor).isNone()){
            throw Exception("cannot set a null descriptor");
            }
        _descriptor = descriptor;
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

    public open func getParent():Directory{
        return _parent;
    }

    public open func setParent(parent:Directory): Unit {
        _parent = parent;
    }

    public open func setInt(tagType:Int32, value:Int32): Unit {
        setObject(tagType, value);
    }

    public open func setIntArray(tagType:Int32, ints:Array<Int64>): Unit {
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

    public open func setStringValueArray(tagType:Int32, strings:ArrayList<String>): Unit {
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

    public func setObject(tagType:Int32,value:Any): Unit{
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

        var interger = getInteger(tagType)
        if(Some(interger).isSome()){
            return interger
        }
        var obj = getObject(tagType)
        if(obj.isNone()){
            throw MetadataException("Tag ${tagType}  cannot be converted to int.  It is of type  ${TypeInfo.of(obj).name}.")
        }
        throw MetadataException("Tag ${getTagName(tagType)}  has not been set -- check using containsTag() first")
    }
 
    public open func getInteger(tagType:Int32):Int32{
        var o = getObject(tagType)
        if(o.isNone()){
            return 0
        }
        var obj = o.getOrThrow()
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

    public open func getStirngArray(tagType:Int32):Array<String>{
        var obj = getObject(tagType)
        var result:Array<String> = Array<String>()
        if(obj.isNone()){
            return result
        }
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
        if(obj.isNone()){
            return []
        }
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
        if(obj.isNone()){
            return arr
        }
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
        var objs = getObject(tagType)
        if(objs.isNone()){
            return arr
        }
        var obj = objs.getOrThrow()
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
        
        return arr
    }

    public open func getDouble(tagType:Int32) : Float64{
        var obj = getObject(tagType)
        if(obj.isNone()){
            return (obj as Float64).getOrThrow()
        }else{

            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("Tag ${getTagName(tagType)} cannot be converted to a Float64.  It is of type ${TypeInfo.of(obj)} .")
    }    
    
    public open func getDoubleObject(tagType:Int32) : Float64{
        var obj = getObject(tagType)
        if(obj.isNone()){
            return 0.0
        }
        if(obj is String || obj is StringValue){
            return Float64.parse((obj as String).getOrThrow())
        }

        return 0.0
    }

    public open func getFloat(tagType:Int32) : Float32{
        var obj = getObject(tagType)
        if(obj.isNone()){
            return (obj as Float32).getOrThrow()
        }else{

            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("Tag ${getTagName(tagType)} cannot be converted to a Float32.  It is of type ${TypeInfo.of(obj)} .")
    }

    public open func getFloatObject(tagType:Int32) : Float32{
        var obj = getObject(tagType)
        if(obj.isNone()){
            return 0.0
        }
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
        throw MetadataException("Tag ${getTagName(tagType)} cannot be converted to a long.  It is of type ${TypeInfo.of(obj)} .")
    }

    public open func getLongObject(tagType:Int32) : Int64{
        var o = getObject(tagType)
        if(o.isNone()){
            return 0
        }
        var obj = o.getOrThrow()
        if(obj is Int32){
            return Int64((obj as Int32).getOrThrow())
        }
        if(obj is Int64){
            return (obj as Int64).getOrThrow()
        }
        return 0
    }

    public open func getBoolean(tagType:Int32):Bool{
        var obj = getBooleanObject(tagType)
        if(Some(obj).isSome()){
            return obj
        }else{

            throw MetadataException("Tag ${tagType}   has not been set -- check using containsTag() first")
        }
        throw MetadataException("Tag ${getTagName(tagType)} cannot be converted to a boolean.  It is of type ${TypeInfo.of(obj)} .")
    }

    public open func getBooleanObject(tagType:Int32):Bool{
        var obj = getBooleanObject(tagType)
        if(Some(obj).isNone()){
            return false
        }
        if(obj is Bool){
            return (obj as Bool).getOrThrow()
        }
        if(obj is String || obj is StringValue){
            return Bool.parse((obj as String).getOrThrow())
        }

        return false
    }

    public open func getDate(tagType:Int32):DateTime{
        return getDate(tagType,"",TimeZone.UTC)
    }

    public open func getDate(tagType:Int32,timezone:TimeZone):DateTime{
        return getDate(tagType,"",timezone)
    }

    public open func getDate(tagType:Int32,subsecond:String,timezone:TimeZone):DateTime{
        return DateTime.of(year:1970,month:1,dayOfMonth:1)
    }

    public open func getRational(tagType:Int32):Rational{
        var obj = getRational(tagType)
        if(Some(obj).isNone()){
            return Option<Rational>.None.getOrThrow()
        }
        if(obj is Rational){
            return (obj as Rational).getOrThrow()
        }

        return Option<Rational>.None.getOrThrow()
    }

    public open func getRationalArray(tagType:Int32):Array<Rational>{ 
        var arr = Array<Rational>()
        var obj = getObject(tagType)
        if(obj.isNone()){
            return arr
        }
        if(obj is Array<Rational>){
            return (obj as Array<Rational>).getOrThrow()
        }
        return arr
    }

    public open func getString(tagType:Int32):String{
        var obj = getObject(tagType)
        if(obj.isNone()){
            println("getStr:None")
            return ""
        }
        var o = obj.getOrThrow()
        if(o is Rational){
            return (o as Rational).getOrThrow().toSimpleString(true)
        }
        var classInfoName = TypeInfo.of(o).name
        if (classInfoName.contains("Array")) {
            var string = StringBuilder()
                if (classInfoName == "Array<Int32>") {
                var obj = (o as Array<Int32>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int32(obj[i]))
                }
            } else if (classInfoName == "Array<Int16>") {
                var obj = (o as Array<Int16>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int16(obj[i]))
                }
            } else if (classInfoName == "Array<Int64>") {
                var obj = (o as Array<Int64>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(Int64(obj[i]))
                }
            } else if (classInfoName == "Array<Float32>") {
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
            } else if (classInfoName == "Array<Float64>") {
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
            } else if (classInfoName == "Array<UInt8>") {
                var obj = (o as Array<UInt8>).getOrThrow()
                for (i in 0..obj.size) {
                    if (i != 0) {
                        string.append(r' ')
                    }
                    string.append(UInt8(Int64(obj[i]) & 0xFF))
                }
            } else {
                println("Unexpected array component type: " + classInfoName)
            }
            return string.toString()
        }

        if(o is Float64){
            return OtherUtil.decimalFormat((o as Float64).getOrThrow(),_floatFormatPattern)
        }
        if(o is Int32){
            return (o as Int32).getOrThrow().toString()
        }
        if(o is Int64){
            return (o as Int64).getOrThrow().toString()
        }
        if(o is String){
            return (o as String).getOrThrow()
        }
        if(o is StringValue){
            return (o as StringValue).getOrThrow().toString()
        }
        return ""
    }

    public open func getString(tagType:Int32,chartset:String):String{
        var bytes = getByteArray(tagType)
        if(Some(bytes).isNone()){
            return ""
        }

        return ""
    }

    public open func getStringValue(tagType:Int32):StringValue{
        var obj = getObject(tagType)
        if(obj.isSome() && obj is StringValue){
            return (obj as StringValue).getOrThrow()
        }
        return Option<StringValue>.None.getOrThrow()
    }

    public func getObject(tagType:Int32):?Any{
        return _tagMap.get(tagType)
    }

    public open func getTagName(tagType: Int32): String {
        var nameMap = getTagNameMap();
        if(nameMap.contains(tagType)){
            return nameMap.get(tagType).getOrThrow();
        }
        return "Unknown tag ${tagType.format("#x")}"
    }
    
    public open func hasTagName(tagType: Int32): Bool{
        return _tagMap.contains(tagType);
    }

    public func getDescription(tagType:Int32):String{
        if(Some(_descriptor).isSome()){
            return _descriptor.getDescription(tagType)
        }
        return ""
    }

    public open func toString(): String {
        var tag:String = "tag"
        var size = _tagMap.size
        if( size > 1){
            tag = "tags"
        }
        return "${getName()} Directory (${size} ${tag})"
    }
}