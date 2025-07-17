/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeSoundDirectory <: QuickTimeDirectory {

    private static let _class_Name = "QuickTimeSoundDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_AUDIO_FORMAT : Int32 = 0x0301

    public static let TAG_NUMBER_OF_CHANNELS : Int32  = 0x0302

    public static let TAG_AUDIO_SAMPLE_SIZE : Int32  = 0x0303

    public static let TAG_AUDIO_SAMPLE_RATE : Int32  = 0x0304

    public static let TAG_SOUND_BALANCE : Int32  = 0x0305

    public init() {
        super()
        this.setDescriptor(QuickTimeSoundDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
        _tagNameMap.add(TAG_AUDIO_FORMAT, "Format")
        _tagNameMap.add(TAG_NUMBER_OF_CHANNELS, "Number of Channels")
        _tagNameMap.add(TAG_AUDIO_SAMPLE_SIZE, "Sample Size")
        _tagNameMap.add(TAG_AUDIO_SAMPLE_RATE, "Sample Rate")
        _tagNameMap.add(TAG_SOUND_BALANCE, "Balance")
    }

    public override func getName(): String {
        return "QuickTime Sound"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
