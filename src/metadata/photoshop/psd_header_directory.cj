/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class PsdHeaderDirectory <: Directory {

    private static let _class_Name = "PsdHeaderDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TAG_CHANNEL_COUNT : Int32 = 1

    public static let TAG_IMAGE_HEIGHT : Int32  = 2

    public static let TAG_IMAGE_WIDTH : Int32  = 3

    public static let TAG_BITS_PER_CHANNEL : Int32  = 4

    public static let TAG_COLOR_MODE : Int32  = 5

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_CHANNEL_COUNT, "Channel Count")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_BITS_PER_CHANNEL, "Bits Per Channel")
        _tagNameMap.add(TAG_COLOR_MODE, "Color Mode")
    }

    public init() {
        super()
        this.setDescriptor(PsdHeaderDescriptor(this))
    }

    public override func getName(): String {
        return "PSD Header"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
