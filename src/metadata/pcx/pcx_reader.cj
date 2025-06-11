/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.pcx

public class PcxReader {

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        reader.setMotorolaByteOrder(false)
        let directory = PcxDirectory()
        metadata.addDirectory(directory)
        try {
            let identifier = reader.getInt8()
            if (identifier != 0x0A) {
                throw ImageProcessingException("Invalid PCX identifier byte")
            }
            directory.setInt(PcxDirectory.TAG_VERSION, Int32(reader.getInt8()))
            let encoding = reader.getInt8()
            if (encoding != 0x01) {
                throw ImageProcessingException("Invalid PCX encoding byte")
            }
            directory.setInt(PcxDirectory.TAG_BITS_PER_PIXEL, Int32(reader.getUInt8()))
            directory.setInt(PcxDirectory.TAG_XMIN, reader.getUInt16())
            directory.setInt(PcxDirectory.TAG_YMIN, reader.getUInt16())
            directory.setInt(PcxDirectory.TAG_XMAX, reader.getUInt16())
            directory.setInt(PcxDirectory.TAG_YMAX, reader.getUInt16())
            directory.setInt(PcxDirectory.TAG_HORIZONTAL_DPI, reader.getUInt16())
            directory.setInt(PcxDirectory.TAG_VERTICAL_DPI, reader.getUInt16())
            directory.setByteArray(PcxDirectory.TAG_PALETTE, reader.getBytes(48))
            reader.skip(1)
            directory.setInt(PcxDirectory.TAG_COLOR_PLANES, Int32(reader.getUInt8()))
            directory.setInt(PcxDirectory.TAG_BYTES_PER_LINE, reader.getUInt16())
            let paletteType = reader.getUInt16()
            if (paletteType != 0) {
                directory.setInt(PcxDirectory.TAG_PALETTE_TYPE, paletteType)
            }
            let hScrSize = reader.getUInt16()
            if (hScrSize != 0) {
                directory.setInt(PcxDirectory.TAG_HSCR_SIZE, hScrSize)
            }
            let vScrSize = reader.getUInt16()
            if (vScrSize != 0) {
                directory.setInt(PcxDirectory.TAG_VSCR_SIZE, vScrSize)
            }
        } catch (ex: Exception) {
            directory.addError("Exception reading PCX file metadata: " + ex.message)
        }
    }
}
