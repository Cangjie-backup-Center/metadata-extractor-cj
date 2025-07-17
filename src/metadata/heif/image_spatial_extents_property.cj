/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif

/**
 * ISO/IEC 23008-12:2017 pg.11
 */
public class ImageSpatialExtentsProperty <: FullBox {
    var width: Int64 = 0

    var height: Int64 = 0

    public init(reader: SequentialReader, box: CustomizeBox) {
        super(reader, box)
        width = reader.getUInt32()
        height = reader.getUInt32()
    }

    public func addMetadata(directory: HeifDirectory): Unit {
        if (!directory.containsTag(HeifDirectory.TAG_IMAGE_WIDTH) && !directory.containsTag(HeifDirectory.TAG_IMAGE_HEIGHT)) {
            directory.setLong(HeifDirectory.TAG_IMAGE_WIDTH, width)
            directory.setLong(HeifDirectory.TAG_IMAGE_HEIGHT, height)
        }
    }
}
