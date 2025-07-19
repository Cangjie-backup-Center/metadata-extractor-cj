/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 23008-12:2017 pg.13
 */
public class PixelInformationBox <: FullBox {
    var numChannels: Int32 = 0

    var channels: Array<Int32>

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        numChannels = Int32(reader.getUInt8())
        channels = Array<Int32>(Int64(numChannels)) { _ => 0 }
        for (i in 0..channels.size) {
            channels[i] = Int32(reader.getUInt8())
        }
    }

    public func addMetadata(directory: HeifDirectory): Unit {
        if (!directory.containsTag(HeifDirectory.TAG_BITS_PER_CHANNEL)) {
            directory.setIntArray(HeifDirectory.TAG_BITS_PER_CHANNEL, channels)
        }
    }
}
