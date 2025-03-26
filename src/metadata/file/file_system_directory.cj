/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.file
import std.collection.*
import metadata_extractor4cj.metadata.Directory


public class FileSystemDirectory <: Directory {

    private static let _class_Name = "FileSystemDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_FILE_NAME:Int32 = 1

    public static let TAG_FILE_SIZE:Int32= 2

    public static let TAG_FILE_MODIFIED_DATE:Int32 = 3

    private static let _tagNameMap = HashMap<Int32, String>()

    static init()    {
        _tagNameMap.add(TAG_FILE_NAME, "File Name")
        _tagNameMap.add(TAG_FILE_SIZE, "File Size")
        _tagNameMap.add(TAG_FILE_MODIFIED_DATE, "File Modified Date")
    }

    public init() {
        super()
        this.setDescriptor(FileSystemDescriptor(this))
    }

    public func getName(): String {
        return "File"
    }

    public func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

}
