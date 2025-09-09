/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

/**
 * These tags can be found in Epson proprietary metadata. The index values are 'fake' but
 * chosen specifically to make processing easier
 *
 */
public class PrintIMDirectory <: Directory {

    private static let _class_Name = "PrintIMDirectory"

    public static let TAG_PRINT_IM_VERSION: Int32 = 0x0000

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_PRINT_IM_VERSION, "PrintIM Version")
    }

    public init() {
        super()
        this.setDescriptor(PrintIMDescriptor(this))
    }

    public override func getName(): String {
        return "PrintIM"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
