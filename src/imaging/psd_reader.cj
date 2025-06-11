/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * Reads metadata stored within PSD file format data.
 *
 */
public class PsdReader {
    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        let directory = PsdHeaderDirectory()
        metadata.addDirectory(directory)
        try {
            let signature = reader.getInt32()
            if (signature != 0x38425053) {
                directory.addError("Invalid PSD file signature")
                return
            }
            let version = reader.getUInt16()
            if (version != 1 && version != 2) {
                directory.addError("Invalid PSD file version (must be 1 or 2)")
                return
            }
            reader.skip(6)
            let channelCount = reader.getUInt16()
            directory.setInt(PsdHeaderDirectory.TAG_CHANNEL_COUNT, channelCount)
            let imageHeight = reader.getInt32()
            directory.setInt(PsdHeaderDirectory.TAG_IMAGE_HEIGHT, imageHeight)
            let imageWidth = reader.getInt32()
            directory.setInt(PsdHeaderDirectory.TAG_IMAGE_WIDTH, imageWidth)
            let bitsPerChannel = reader.getUInt16()
            directory.setInt(PsdHeaderDirectory.TAG_BITS_PER_CHANNEL, bitsPerChannel)
            let colorMode = reader.getUInt16()
            directory.setInt(PsdHeaderDirectory.TAG_COLOR_MODE, colorMode)
        } catch (e: IOException) {
            directory.addError("Unable to read PSD header")
            return
        }
        try {
            let sectionLength = reader.getUInt32()
            reader.skip(sectionLength)
        } catch (e: IOException) {
            return
        }
        try {
            let sectionLength = reader.getUInt32()
            if (sectionLength  > Int64.Max) {
                throw Exception("Invalid section length")
            }
            PhotoshopReader().extract(reader, Int64(sectionLength), metadata)
        } catch (e: IOException) { 
            // ignore
        }
    }
}
