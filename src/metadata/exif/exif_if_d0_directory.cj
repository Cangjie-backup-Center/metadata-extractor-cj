/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifIFD0Directory <: ExifDirectoryBase{

    private static let _class_Name = "ExifIFD0Directory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_EXIF_SUB_IFD_OFFSET :Int32 = 0x8769

    public static let TAG_GPS_INFO_OFFSET :Int32 = 0x8825

    public init() {
        super()
        this.setDescriptor(ExifIFD0Descriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        addExifTagNames(_tagNameMap);
    }

    public override func getName():String{
        return "Exif IFD0"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
