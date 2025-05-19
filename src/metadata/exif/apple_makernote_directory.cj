/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class AppleMakernoteDirectory <: Directory {

    private static let _class_Name = "AppleMakernoteDirectory"

    public static let TAG_RUN_TIME: Int32 = 0x0003

    public static let TAG_ACCELERATION_VECTOR: Int32 = 0x0008

    public static let TAG_HDR_IMAGE_TYPE: Int32 = 0x000a

    public static let TAG_BURST_UUID: Int32 = 0x000b

    public static let TAG_CONTENT_IDENTIFIER: Int32 = 0x0011

    public static let TAG_IMAGE_UNIQUE_ID: Int32 = 0x0015

    public static let TAG_LIVE_PHOTO_ID: Int32 = 0x0017

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_RUN_TIME, "Run Time")
        _tagNameMap.add(TAG_ACCELERATION_VECTOR, "Acceleration Vector")
        _tagNameMap.add(TAG_HDR_IMAGE_TYPE, "HDR Image Type")
        _tagNameMap.add(TAG_BURST_UUID, "Burst UUID")
        _tagNameMap.add(TAG_CONTENT_IDENTIFIER, "Content Identifier")
        _tagNameMap.add(TAG_IMAGE_UNIQUE_ID, "Image Unique ID")
        _tagNameMap.add(TAG_LIVE_PHOTO_ID, "Live Photo ID")
    }

    public init() {
        super()
        this.setDescriptor(AppleMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Apple Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
