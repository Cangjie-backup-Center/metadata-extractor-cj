/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * ISO/IEC 14496-12:2015 pg.159
 */
public class ColourInformationBox <: CustomizeBox {

    var colourType: String

    var colourPrimaries: Int32 = 0

    var transferCharacteristics: Int32 = 0

    var matrixCoefficients: Int32 = 0

    var fullRangeFlag: Int32 = 0

    public init(reader: SequentialReader, box: CustomizeBox, metadata: Metadata) {
        super(box)
        colourType = reader.getString(4)
        if (colourType == "nclx") {
            colourPrimaries = reader.getUInt16()
            transferCharacteristics = reader.getUInt16()
            matrixCoefficients = reader.getUInt16()
            fullRangeFlag = (Int32(reader.getUInt8()) & 0x80) >> 7
        } else if (colourType == "rICC") {
            let buffer = reader.getBytes(Int32(size - 12))
            IccReader().extract(ByteArrayReader(buffer), metadata)
        } else if (colourType == "prof") {
            let buffer = reader.getBytes(Int32(size - 12))
            IccReader().extract(ByteArrayReader(buffer), metadata)
        }
    }
    public func addMetadata(directory: HeifDirectory): Unit { _ = directory }
}
