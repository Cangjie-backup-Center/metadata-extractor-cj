/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.avi

public class AviDirectory <: Directory {

    private static let _class_Name = "AviDirectory"

    public static let TAG_FRAMES_PER_SECOND: Int32 = 1
    public static let TAG_SAMPLES_PER_SECOND: Int32 = 2
    public static let TAG_DURATION: Int32 = 3
    public static let TAG_VIDEO_CODEC: Int32 = 4
    public static let TAG_AUDIO_CODEC: Int32 = 5
    public static let TAG_WIDTH: Int32 = 6
    public static let TAG_HEIGHT: Int32 = 7
    public static let TAG_STREAMS: Int32 = 8

    public static let TAG_DATETIME_ORIGINAL: Int32 = 320

    public static let CHUNK_STREAM_HEADER: String = "strh"
    public static let CHUNK_MAIN_HEADER: String = "avih"

    public static let CHUNK_DATETIME_ORIGINAL: String = "IDIT"

    public static let LIST_HEADER: String = "hdrl"
    public static let LIST_STREAM_HEADER: String = "strl"

    public static let FORMAT: String = "AVI "

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_FRAMES_PER_SECOND, "Frames Per Second")
        _tagNameMap.add(TAG_SAMPLES_PER_SECOND, "Samples Per Second")
        _tagNameMap.add(TAG_DURATION, "Duration")
        _tagNameMap.add(TAG_VIDEO_CODEC, "Video Codec")
        _tagNameMap.add(TAG_AUDIO_CODEC, "Audio Codec")
        _tagNameMap.add(TAG_WIDTH, "Width")
        _tagNameMap.add(TAG_HEIGHT, "Height")
        _tagNameMap.add(TAG_STREAMS, "Stream Count")
        _tagNameMap.add(TAG_DATETIME_ORIGINAL, "Date/Time Original")
    }

    public init() {
        super()
        this.setDescriptor(AviDescriptor(this))
    }

    public override func getName(): String {
        return "AVI"
    }
    
    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}