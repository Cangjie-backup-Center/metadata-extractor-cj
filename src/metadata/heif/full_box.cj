/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.7
 */
public open class FullBox <: CustomizeBox {
    var flags: Array<UInt8>

    var version: Int32 = 0

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(box)
        version = Int32(reader.getUInt8())
        flags = reader.getBytes(3)
    }

    public init(box: FullBox) {
        super(box)
        this.version = box.version
        this.flags = box.flags
    }
}
