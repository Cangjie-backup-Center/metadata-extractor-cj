/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.ico

public class IcoReader {

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {

        reader.setMotorolaByteOrder(false)
        var types: Int32
        var imageCount: Int32
        try {
            let reserved = reader.getUInt16()
            if (reserved != 0) {
                let directory = IcoDirectory()
                directory.addError("Invalid header bytes")
                metadata.addDirectory(directory)
                return
            }
            types = reader.getUInt16()
            if (types != 1 && types != 2) {
                let directory = IcoDirectory()
                directory.addError("Invalid type " + "${types}" + " -- expecting 1 or 2")
                metadata.addDirectory(directory)
                return
            }
            imageCount = reader.getUInt16()
            if (imageCount == 0) {
                let directory = IcoDirectory()
                directory.addError("Image count cannot be zero")
                metadata.addDirectory(directory)
                return
            }
        } catch (ex: Exception) {
            let directory = IcoDirectory()
            directory.addError("Exception reading ICO file metadata: " + ex.message)
            metadata.addDirectory(directory)
            return
        }
        for (i in 0..imageCount) {
            let directory = IcoDirectory()
            try {
                directory.setInt(IcoDirectory.TAG_IMAGE_TYPE, types)
                let imageWidth = reader.getUInt8()
                let imageHeight = reader.getUInt8()
                if (imageWidth == 0) {
                    directory.setInt(IcoDirectory.TAG_IMAGE_WIDTH, 256)
                } else {
                    directory.setInt(IcoDirectory.TAG_IMAGE_WIDTH, Int32(imageWidth))
                }
                if (imageHeight == 0) {
                    directory.setInt(IcoDirectory.TAG_IMAGE_HEIGHT, 256)
                } else {
                    directory.setInt(IcoDirectory.TAG_IMAGE_HEIGHT, Int32(imageHeight))
                }
                directory.setInt(IcoDirectory.TAG_COLOUR_PALETTE_SIZE, Int32(reader.getUInt8()))
                reader.getUInt8()
                if (types == 1) {
                    directory.setInt(IcoDirectory.TAG_COLOUR_PLANES, reader.getUInt16())
                    directory.setInt(IcoDirectory.TAG_BITS_PER_PIXEL, reader.getUInt16())
                } else {
                    directory.setInt(IcoDirectory.TAG_CURSOR_HOTSPOT_X, reader.getUInt16())
                    directory.setInt(IcoDirectory.TAG_CURSOR_HOTSPOT_Y, reader.getUInt16())
                }
                directory.setLong(IcoDirectory.TAG_IMAGE_SIZE_BYTES, reader.getUInt32())
                directory.setLong(IcoDirectory.TAG_IMAGE_OFFSET_BYTES, reader.getUInt32())
            } catch (ex: Exception) {
                directory.addError("Exception reading ICO file metadata: " + ex.message)
            }
            metadata.addDirectory(directory)
        }
    }
}
