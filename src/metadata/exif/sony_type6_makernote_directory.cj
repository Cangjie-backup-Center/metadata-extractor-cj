/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyType6MakernoteDirectory <: Directory {

    private static let _class_Name = "SonyType1MakernoteDirectory"

    public static let TAG_MAKERNOTE_THUMB_OFFSET: Int32 = 0x0513

    public static let TAG_MAKERNOTE_THUMB_LENGTH: Int32 = 0x0514

    public static let TAG_MAKERNOTE_THUMB_VERSION: Int32 = 0x2000

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_MAKERNOTE_THUMB_OFFSET, "Makernote Thumb Offset")
        _tagNameMap.add(TAG_MAKERNOTE_THUMB_LENGTH, "Makernote Thumb Length")
        _tagNameMap.add(TAG_MAKERNOTE_THUMB_VERSION, "Makernote Thumb Version")
    }

    public init() {
        super()
        this.setDescriptor(SonyType6MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Sony Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
