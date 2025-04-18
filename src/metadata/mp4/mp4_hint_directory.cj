/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*
import std.collection.*


public class Mp4HintDirectory <: Mp4MediaDirectory {

    private static let _class_Name = "Mp4HintDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_MAX_PDU_SIZE:Int32 = 101

    public static let TAG_AVERAGE_PDU_SIZE:Int32 = 102

    public static let TAG_MAX_BITRATE:Int32 = 103

    public static let TAG_AVERAGE_BITRATE:Int32 = 104

    public init() {
        super()
        this.setDescriptor(Mp4HintDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        Mp4MediaDirectory.addMp4MediaTags(_tagNameMap)
        _tagNameMap.add(TAG_MAX_PDU_SIZE, "Max PDU Size")
        _tagNameMap.add(TAG_AVERAGE_PDU_SIZE, "Average PDU Size")
        _tagNameMap.add(TAG_MAX_BITRATE, "Max Bitrate")
        _tagNameMap.add(TAG_AVERAGE_BITRATE, "Average Bitrate")
    }

    public override func getName(): String {
        return "MP4 Hint"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
