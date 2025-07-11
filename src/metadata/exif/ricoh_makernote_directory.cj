/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class RicohMakernoteDirectory <: Directory {

    private static let _class_Name = "RicohMakernoteDirectory"

    public static let TAG_MAKERNOTE_DATA_TYPE: Int32 = 0x0001

    public static let TAG_VERSION: Int32 = 0x0002

    public static let TAG_PRINT_IMAGE_MATCHING_INFO: Int32 = 0x0E00

    public static let TAG_RICOH_CAMERA_INFO_MAKERNOTE_SUB_IFD_POINTER: Int32 = 0x2001

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_MAKERNOTE_DATA_TYPE, "Makernote Data Type")
        _tagNameMap.add(TAG_VERSION, "Version")
        _tagNameMap.add(TAG_PRINT_IMAGE_MATCHING_INFO, "Print Image Matching (PIM) Info")
        _tagNameMap.add(TAG_RICOH_CAMERA_INFO_MAKERNOTE_SUB_IFD_POINTER, "Ricoh Camera Info Makernote Sub-IFD")
    }

    public init() {
        super()
        this.setDescriptor(RicohMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Ricoh Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
