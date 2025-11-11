/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import std.collection.*


public class ErrorDirectory <: Directory {

    private static let _class_Name = "ErrorDirectory"

    public init() {
        super()
    }

    public init(error: String) {
        super()
        super.addError(error)
    }

    public override func getName(): String {
        return "Error"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return HashMap<Int32, String>()
    }

    public override func getTagName(tagType: Int32): String {
        _ = tagType
        return ""
    }

    public override func hasTagName(tagType: Int32): Bool {
        _ = tagType
        return false
    }

    public override func setObject(tagType: Int32, value: Any): Unit {
        _ = tagType
        _ = value
        throw UnsupportedException("Cannot add value to ErrorDirectory.")
    }

    public override func getClassName():String {
        return _class_Name
    }
}
