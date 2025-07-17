/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 23008-12:2017 pg.15
 */
public class ImageRotationBox <: CustomizeBox {
    var angle: Int32 = 0

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(box)
        angle = Int32(reader.getUInt8()) & 0x03
    }

    public func addMetadata(directory: HeifDirectory): Unit {
        if (!directory.containsTag(HeifDirectory.TAG_IMAGE_ROTATION)) {
            directory.setInt(HeifDirectory.TAG_IMAGE_ROTATION, angle)
        }
    }
}
