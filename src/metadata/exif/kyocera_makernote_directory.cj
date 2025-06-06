/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class KyoceraMakernoteDirectory <: Directory {

    private static let _class_Name = "KyoceraMakernoteDirectory"

    public static let TAG_PROPRIETARY_THUMBNAIL: Int32 = 0x0001

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_PROPRIETARY_THUMBNAIL, "Proprietary Thumbnail Format Data")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
    }

    public init() {
        super()
        this.setDescriptor(KyoceraMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Kyocera/Contax Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
