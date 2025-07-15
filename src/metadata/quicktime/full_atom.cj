/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap1/qtff1.html#//apple_ref/doc/uid/TP40000939-CH203-38195
 *
 */
public open class FullAtom <: Atom {
    
    public var version: Int32 = 0

    public var flags: Array<UInt8>

    public init(reader: SequentialReader, atom: Atom) {
        super(atom)
        version = Int32(reader.getUInt8())
        flags = reader.getBytes(3)
    }
}
