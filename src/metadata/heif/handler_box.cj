/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 14496-12:2015 pg.30
 * ISO/IEC 23008-12:2017 pg.22
 */
public class HandlerBox <: FullBox {
    var handlerType: String

    var name: String

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        reader.skip(4)
        handlerType = reader.getString(4)
        reader.skip(12)
        name = reader.getNullTerminatedString(Int32(box.size - 32),  Charsets.UTF8,true)
    }

    public func getHandlerType(): String {
        return handlerType
    }
}
