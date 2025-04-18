/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4
import std.collection.*

public class Mp4SoundDirectory <: Mp4MediaDirectory {

    private static let _class_name:String = "Mp4SoundDirectory"

    public override func getClassName():String{
        return _class_name
    }

    public static let TAG_AUDIO_FORMAT:Int32 = 301

    public static let TAG_NUMBER_OF_CHANNELS:Int32 = 302

    public static let TAG_AUDIO_SAMPLE_SIZE:Int32 = 303

    public static let TAG_AUDIO_SAMPLE_RATE:Int32 = 304

    public static let TAG_SOUND_BALANCE:Int32 = 305

    public init() {
        super()
        this.setDescriptor(Mp4SoundDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        Mp4MediaDirectory.addMp4MediaTags(_tagNameMap)
        _tagNameMap.add(TAG_AUDIO_FORMAT, "Format")
        _tagNameMap.add(TAG_NUMBER_OF_CHANNELS, "Number of Channels")
        _tagNameMap.add(TAG_AUDIO_SAMPLE_SIZE, "Sample Size")
        _tagNameMap.add(TAG_AUDIO_SAMPLE_RATE, "Sample Rate")
        _tagNameMap.add(TAG_SOUND_BALANCE, "Balance")
    }

    public override func getName(): String {
        return "MP4 Sound"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
