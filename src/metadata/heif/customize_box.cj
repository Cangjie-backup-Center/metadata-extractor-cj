/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public open class CustomizeBox {
    public var size: Int64

    public var typeStr: String = ""

    var usertype: String = ""

    public init(reader: SequentialReader) {
        this.size = reader.getUInt32()
        this.typeStr = reader.getString(4)
        if (size == 1) {
            size = reader.getInt64()
        } else if (size == 0) {
            size = -1
        }
        if (typeStr == "uuid") {
            usertype = reader.getString(16)
        }
    }

    public init(box: CustomizeBox) {
        this.size = box.size
        this.typeStr = box.typeStr
        this.usertype = box.usertype
    }

    public func toString(): String {
        return "boxString: typeStr:${typeStr} size:${size} usertype:${usertype}"
    }
}
