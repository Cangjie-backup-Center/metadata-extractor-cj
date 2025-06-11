/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.webp


public class WebpDirectory <: Directory {

    private static let _class_Name = "WebpDirectory"

    public static let TAG_IMAGE_HEIGHT: Int32 = 1

    public static let TAG_IMAGE_WIDTH: Int32 = 2

    public static let TAG_HAS_ALPHA: Int32 = 3

    public static let TAG_IS_ANIMATION: Int32 = 4

    public static let CHUNK_VP8X: String = "VP8X"

    public static let CHUNK_VP8L: String = "VP8L"

    public static let CHUNK_VP8: String = "VP8 "

    public static let CHUNK_EXIF: String = "EXIF"

    public static let CHUNK_ICCP: String = "ICCP"

    public static let CHUNK_XMP: String = "XMP "

    public static let FORMAT: String = "WEBP"

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_HAS_ALPHA, "Has Alpha")
        _tagNameMap.add(TAG_IS_ANIMATION, "Is Animation")
    }

    public init() {
        super()
        this.setDescriptor(WebpDescriptor(this))
    }

    public override func getName(): String {
        return "WebP"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
