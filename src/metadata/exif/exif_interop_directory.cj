/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifInteropDirectory <: ExifDirectoryBase {

    private static let _class_Name = "ExifInteropDirectory"

    public func getClassName():String {
        return _class_Name
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        addExifTagNames(_tagNameMap)
    }

    public init() {
        super()
        this.setDescriptor(ExifInteropDescriptor(this))
    }

    public override func getName(): String {
        return "Interoperability"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
