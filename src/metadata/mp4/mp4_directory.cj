/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import std.collection.*


public open class Mp4Directory <: Directory {

    private static let _class_name:String = "Mp4Directory"

    public open func getClassName():String{
        return _class_name
    }

    public static let TAG_CREATION_TIME:Int32 = 0x0100

    public static let TAG_MODIFICATION_TIME:Int32 = 0x0101

    public static let TAG_TIME_SCALE:Int32 = 0x0102

    public static let TAG_DURATION:Int32 = 0x0103

    public static let TAG_DURATION_SECONDS:Int32 = 0x0104

    public static let TAG_PREFERRED_RATE:Int32 = 0x0105

    public static let TAG_PREFERRED_VOLUME:Int32 = 0x0106

    public static let TAG_PREVIEW_TIME:Int32 = 0x0108

    public static let TAG_PREVIEW_DURATION:Int32 = 0x0109

    public static let TAG_POSTER_TIME:Int32 = 0x010A

    public static let TAG_SELECTION_TIME:Int32 = 0x010B

    public static let TAG_SELECTION_DURATION:Int32 = 0x010C

    public static let TAG_CURRENT_TIME:Int32 = 0x010D

    public static let TAG_NEXT_TRACK_ID:Int32 = 0x010E

    public static let TAG_TRANSFORMATION_MATRIX:Int32 = 0x010F

    public static let TAG_ROTATION:Int32 = 0x0200

    public static let TAG_LATITUDE:Int32 = 0x2001

    public static let TAG_LONGITUDE:Int32 = 0x2002

    public static let TAG_MEDIA_TIME_SCALE:Int32 = 0x0306

    public static let TAG_MAJOR_BRAND:Int32 = 1

    public static let TAG_MINOR_VERSION:Int32 = 2

    public static let TAG_COMPATIBLE_BRANDS:Int32 = 3

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_MAJOR_BRAND, "Major Brand")
        _tagNameMap.add(TAG_MINOR_VERSION, "Minor Version")
        _tagNameMap.add(TAG_COMPATIBLE_BRANDS, "Compatible Brands")

        _tagNameMap.add(TAG_CREATION_TIME, "Creation Time")
        _tagNameMap.add(TAG_MODIFICATION_TIME, "Modification Time")
        _tagNameMap.add(TAG_TIME_SCALE, "Media Time Scale")
        _tagNameMap.add(TAG_DURATION, "Duration")
        _tagNameMap.add(TAG_DURATION_SECONDS, "Duration in Seconds")
        _tagNameMap.add(TAG_PREFERRED_RATE, "Preferred Rate")
        _tagNameMap.add(TAG_PREFERRED_VOLUME, "Preferred Volume")
        _tagNameMap.add(TAG_PREVIEW_TIME, "Preview Time")
        _tagNameMap.add(TAG_PREVIEW_DURATION, "Preview Duration")
        _tagNameMap.add(TAG_POSTER_TIME, "Poster Time")
        _tagNameMap.add(TAG_SELECTION_TIME, "Selection Time")
        _tagNameMap.add(TAG_SELECTION_DURATION, "Selection Duration")
        _tagNameMap.add(TAG_CURRENT_TIME, "Current Time")
        _tagNameMap.add(TAG_NEXT_TRACK_ID, "Next Track ID")
        _tagNameMap.add(TAG_TRANSFORMATION_MATRIX, "Transformation Matrix")
        _tagNameMap.add(TAG_ROTATION, "Rotation")
        _tagNameMap.add(TAG_LATITUDE, "Latitude")
        _tagNameMap.add(TAG_LONGITUDE, "Longitude")
        _tagNameMap.add(TAG_MEDIA_TIME_SCALE, "Media Time Scale")
    }

    public init() {
    }

    public func setDescriptor():Unit{
        this.setDescriptor(Mp4Descriptor(this))
    }

    public open func getName(): String {
        return "MP4"
    }

    protected open func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
