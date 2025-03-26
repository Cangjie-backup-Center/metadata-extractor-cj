/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.file
import metadata_extractor4cj.metadata.*
import std.collection.*

public class FileTypeDirectory <: Directory {

    private static let _class_Name = "FileTypeDirectory"

    public override func getClassName():String {
        return _class_Name
    }
    public static let TAG_DETECTED_FILE_TYPE_NAME:Int32 = 1

    public static let TAG_DETECTED_FILE_TYPE_LONG_NAME:Int32 = 2

    public static let TAG_DETECTED_FILE_MIME_TYPE:Int32 = 3

    public static let TAG_EXPECTED_FILE_NAME_EXTENSION:Int32 = 4

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_DETECTED_FILE_TYPE_NAME, "Detected File Type Name")
        _tagNameMap.add(TAG_DETECTED_FILE_TYPE_LONG_NAME, "Detected File Type Long Name")
        _tagNameMap.add(TAG_DETECTED_FILE_MIME_TYPE, "Detected MIME Type")
        _tagNameMap.add(TAG_EXPECTED_FILE_NAME_EXTENSION, "Expected File Name Extension")
    }

    public init(fileType: FileType) {
        super()
        this.setDescriptor(FileTypeDescriptor(this))
        setString(TAG_DETECTED_FILE_TYPE_NAME, fileType.getName())
        setString(TAG_DETECTED_FILE_TYPE_LONG_NAME, fileType.getLongName())
        if (!fileType.getMimeType().isEmpty()) {
            setString(TAG_DETECTED_FILE_MIME_TYPE, fileType.getMimeType())
        }
        if (!fileType.getCommonExtension().isEmpty()) {
            setString(TAG_EXPECTED_FILE_NAME_EXTENSION, fileType.getCommonExtension())
        }
    }

    public override func getName(): String {
        return "File Type"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
