/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import std.collection.*


public abstract class Mp4MediaDirectory <: Mp4Directory {

    private static let _class_name:String = "Mp4MediaDirectory"

    public open func getClassName():String{
        return _class_name
    }

    public init() {
        super()
    }

    public static let TAG_CREATION_TIME_MEDIA:Int32 = 101

    public static let TAG_MODIFICATION_TIME_MEDIA:Int32 = 102

    public static let TAG_DURATION_MEDIA:Int32 = 103

    public static let TAG_LANGUAGE_CODE_MEDIA:Int32 = 104

    public static func addMp4MediaTags(map: HashMap<Int32, String>): Unit {
        map.add(TAG_CREATION_TIME_MEDIA, "Creation Time")
        map.add(TAG_MODIFICATION_TIME_MEDIA, "Modification Time")
        map.add(TAG_DURATION_MEDIA, "Duration")
        map.add(TAG_LANGUAGE_CODE_MEDIA, "ISO 639-2 Language Code")
    }
}
