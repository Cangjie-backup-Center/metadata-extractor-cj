/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp3

public class Mp3Directory <: Directory {

    private static let _class_Name = "Mp3Directory"

    public static let TAG_ID: Int32 = 1
    public static let TAG_LAYER: Int32 = 2
    public static let TAG_BITRATE: Int32 = 3
    public static let TAG_FREQUENCY: Int32 = 4
    public static let TAG_MODE: Int32 = 5
    public static let TAG_EMPHASIS: Int32 = 6
    public static let TAG_COPYRIGHT: Int32 = 7
    public static let TAG_FRAME_SIZE: Int32 = 8

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_ID, "ID")
        _tagNameMap.add(TAG_LAYER, "Layer")
        _tagNameMap.add(TAG_BITRATE, "Bitrate")
        _tagNameMap.add(TAG_FREQUENCY, "Frequency")
        _tagNameMap.add(TAG_MODE, "Mode")
        _tagNameMap.add(TAG_EMPHASIS, "Emphasis Method")
        _tagNameMap.add(TAG_COPYRIGHT, "Copyright")
        _tagNameMap.add(TAG_FRAME_SIZE, "Frame Size")
    }

    public init() {
        super()
        this.setDescriptor(Mp3Descriptor(this))
    }

    public func getName(): String {
        return "MP3"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}