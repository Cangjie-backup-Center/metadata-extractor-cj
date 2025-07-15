/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public abstract class QuickTimeMediaDirectory <: QuickTimeDirectory {
    public init() {
        super()
    }

    public static let TAG_CREATION_TIME_MEDIA : Int32 = 0x5001

    public static let TAG_MODIFICATION_TIME_MEDIA : Int32  = 0x5002

    public static let TAG_DURATION_MEDIA : Int32  = 0x5003

    protected static func addQuickTimeMediaTags(map: HashMap<Int32, String>): Unit {
        map.add(TAG_CREATION_TIME_MEDIA, "Creation Time")
        map.add(TAG_MODIFICATION_TIME_MEDIA, "Modification Time")
        map.add(TAG_DURATION_MEDIA, "Duration")
        map.add(QuickTimeMediaDirectory.TAG_CREATION_TIME,"Creation Time")
        map.add(QuickTimeMediaDirectory.TAG_MODIFICATION_TIME,"Modification Time")
    }
}
