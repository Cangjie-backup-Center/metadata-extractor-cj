/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.80
 */
public class PrimaryItemBox <: FullBox {
    var itemID: Int64 = 0

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        if (version == 0) {
            itemID = Int64(reader.getUInt16())
        } else {
            itemID = reader.getUInt32()
        }
    }
}
