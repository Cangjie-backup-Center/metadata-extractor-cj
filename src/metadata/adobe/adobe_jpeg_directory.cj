/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.adobe


public class AdobeJpegDirectory <: Directory {

    private static let _class_Name = "AdobeJpegDirectory"

    public static let TAG_DCT_ENCODE_VERSION: Int32 = 0

    public static let TAG_APP14_FLAGS0: Int32 = 1

    public static let TAG_APP14_FLAGS1: Int32 = 2

    public static let TAG_COLOR_TRANSFORM: Int32 = 3

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_DCT_ENCODE_VERSION, "DCT Encode Version")
        _tagNameMap.add(TAG_APP14_FLAGS0, "Flags 0")
        _tagNameMap.add(TAG_APP14_FLAGS1, "Flags 1")
        _tagNameMap.add(TAG_COLOR_TRANSFORM, "Color Transform")
    }

    public init() {
        super()
        this.setDescriptor(AdobeJpegDescriptor(this))
    }

    public override func getName(): String {
        return "Adobe JPEG"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
