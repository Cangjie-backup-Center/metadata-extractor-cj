/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public open class SampleDescription {
    var sampleDescriptionSize: Int64 = 0

    var dataFormat: String

    var dataReferenceIndex: Int32 = 0

    public init(reader: SequentialReader) {
        sampleDescriptionSize = reader.getUInt32()
        dataFormat = reader.getString(4)
        reader.skip(6)
        dataReferenceIndex = reader.getUInt16()
    }
}