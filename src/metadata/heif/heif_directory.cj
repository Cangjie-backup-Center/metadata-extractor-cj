/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public class HeifDirectory <: Directory {

    private static let _class_Name = "HeifDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_MAJOR_BRAND : Int32 = 1

    public static let TAG_MINOR_VERSION : Int32  = 2

    public static let TAG_COMPATIBLE_BRANDS : Int32  = 3

    public static let TAG_IMAGE_WIDTH : Int32  = 4

    public static let TAG_IMAGE_HEIGHT : Int32  = 5

    public static let TAG_IMAGE_ROTATION : Int32  = 6

    public static let TAG_BITS_PER_CHANNEL : Int32  = 7

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_MAJOR_BRAND, "Major Brand")
        _tagNameMap.add(TAG_MINOR_VERSION, "Minor Version")
        _tagNameMap.add(TAG_COMPATIBLE_BRANDS, "Compatible Brands")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Height")
        _tagNameMap.add(TAG_IMAGE_ROTATION, "Rotation")
        _tagNameMap.add(TAG_BITS_PER_CHANNEL, "Bits Per Channel")
    }

    public init() {
        super()
        this.setDescriptor(HeifDescriptor(this))
    }

    public override func getName(): String {
        return "HEIF"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
