/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime
/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap1/qtff1.html#//apple_ref/doc/uid/TP40000939-CH203-38190
 *
 */
public open class Atom {
    public var size: Int64 = 0

    public var Type: String = ""

    public init(reader: SequentialReader) {
        this.size = reader.getUInt32()
        if (size == 0) {
            this.size = reader.getUInt32()
        }
        this.Type = reader.getString(4)
        if (size == 1) {
            this.size = reader.getInt64()
        } else if (size == 0) {
            this.size = -1
        }
    }

    public init(atom: Atom) {
        this.size = atom.size
        this.Type = atom.Type
    }
}
