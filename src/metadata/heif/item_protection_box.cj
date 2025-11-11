/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.80, 89-90
 */
public class ItemProtectionBox <: FullBox {
    var protectionCount: Int32 = 0

    var protectionSchemes: ArrayList<ProtectionSchemeInfoBox> 

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        protectionCount = reader.getUInt16()
        protectionSchemes = ArrayList<ProtectionSchemeInfoBox>(Int64(protectionCount))
        for (i in 1..=protectionCount) {
            protectionSchemes.add(ProtectionSchemeInfoBox(reader, box))
        }
    }
}


class ProtectionSchemeInfoBox <: CustomizeBox {
    init(reader: SequentialReader, box: CustomizeBox) {
        super(box)
        _ = reader
    }
}


class OriginalFormatBox <: CustomizeBox {
    var dataFormat: String
    
    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader)
        dataFormat = reader.getString(4)
        _ = box
    }
}
