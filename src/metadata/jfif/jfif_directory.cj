/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jfif


public class JfifDirectory <: Directory {

    private static let _class_Name = "JfifDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_VERSION : Int32 = 5

    public static let TAG_UNITS : Int32 = 7

    public static let TAG_RESX : Int32 = 8

    public static let TAG_RESY : Int32 = 10

    public static let TAG_THUMB_WIDTH : Int32 = 12

    public static let TAG_THUMB_HEIGHT : Int32 = 13

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_VERSION, "Version")
        _tagNameMap.add(TAG_UNITS, "Resolution Units")
        _tagNameMap.add(TAG_RESY, "Y Resolution")
        _tagNameMap.add(TAG_RESX, "X Resolution")
        _tagNameMap.add(TAG_THUMB_WIDTH, "Thumbnail Width Pixels")
        _tagNameMap.add(TAG_THUMB_HEIGHT, "Thumbnail Height Pixels")
    }

    public init() {
        super()
        this.setDescriptor(JfifDescriptor(this))
    }

    public override func getName(): String {
        return "JFIF"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getVersion(): ?Int32 {
        return getInt(JfifDirectory.TAG_VERSION)
    }

    public func getResUnits(): ?Int32 {
        return getInt(JfifDirectory.TAG_UNITS)
    }

    public func getImageWidth(): ?Int32 {
        return getInt(JfifDirectory.TAG_RESY)
    }

    public func getResY(): ?Int32 {
        return getInt(JfifDirectory.TAG_RESY)
    }

    public func getImageHeight(): ?Int32 {
        return getInt(JfifDirectory.TAG_RESX)
    }

    public func getResX(): ?Int32 {
        return getInt(JfifDirectory.TAG_RESX)
    }
}
