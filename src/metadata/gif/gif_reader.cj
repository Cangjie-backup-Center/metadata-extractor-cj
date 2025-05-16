/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif

import metadata_extractor4cj.metadata.bmp.BmpHeaderDescriptor
import metadata_extractor4cj.metadata.icc.*

public class GifReader {

    private static let GIF_87A_VERSION_IDENTIFIER: String = "87a"

    private static let GIF_89A_VERSION_IDENTIFIER: String = "89a"

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {

        reader.setMotorolaByteOrder(false)
        var header: GifHeaderDirectory
        try {
            header = readGifHeader(reader)
            metadata.addDirectory(header)
        } catch (e: Exception) {
            metadata.addDirectory(ErrorDirectory("Exception processing GIF data"));
            return
        }
        if (header.hasErrors()) {
            return
        }
        try {
            var globalColorTableSize: ?Int64 = None
            try {
                let hasGlobalColorTable = header.getBoolean(GifHeaderDirectory.TAG_HAS_GLOBAL_COLOR_TABLE).getOrThrow()
                if (hasGlobalColorTable) {
                    globalColorTableSize = Int64(header.getInteger(GifHeaderDirectory.TAG_COLOR_TABLE_SIZE).getOrThrow())
                }
            } catch (e: MetadataException) {
                metadata.addDirectory(ErrorDirectory("GIF did not had hasGlobalColorTable bit."))
            }
            if (let Some(vs) <- globalColorTableSize) {
                reader.skip(3 * vs)
            }
            while (true) {
                let marker: UInt8
                try {
                    marker = reader.getInt8()
                } catch (ex: Exception) {
                    return
                }
                match (marker) {
                    case 0x21 => readGifExtensionBlock(reader, metadata)
                    case 0x2c =>
                        metadata.addDirectory(readImageBlock(reader))
                        skipBlocks(reader)
                    case 0x3b => return
                    case _ =>
                        metadata.addDirectory(ErrorDirectory("Unknown gif block marker found."))
                        return
                }
            }
        } catch (e: Exception) {
            metadata.addDirectory(ErrorDirectory("Exception processing GIF data"))
        }
    }

    private static func readGifHeader(reader: SequentialReader): GifHeaderDirectory {
        let headerDirectory = GifHeaderDirectory()
        let signature = reader.getString(3)
        if (!(signature == "GIF")) {
            headerDirectory.addError("Invalid GIF file signature")
            return headerDirectory
        }
        let version = reader.getString(3)
        if (!(version == GIF_87A_VERSION_IDENTIFIER) && !(version == GIF_89A_VERSION_IDENTIFIER)) {
            headerDirectory.addError("Unexpected GIF version")
            return headerDirectory
        }
        headerDirectory.setString(GifHeaderDirectory.TAG_GIF_FORMAT_VERSION, version)
        headerDirectory.setInt(GifHeaderDirectory.TAG_IMAGE_WIDTH, reader.getUInt16())
        headerDirectory.setInt(GifHeaderDirectory.TAG_IMAGE_HEIGHT, reader.getUInt16())
        let flags = reader.getUInt8()
        let colorTableSize = Int32(1 << ((flags & 7) + 1))
        let bitsPerPixel = Int32(((flags & 0x70) >> 4) + 1)
        let hasGlobalColorTable = (flags >> 7) != 0
        headerDirectory.setInt(GifHeaderDirectory.TAG_COLOR_TABLE_SIZE, colorTableSize)
        if (version == GIF_89A_VERSION_IDENTIFIER) {
            let isColorTableSorted = (flags & 8) != 0
            headerDirectory.setBoolean(GifHeaderDirectory.TAG_IS_COLOR_TABLE_SORTED, isColorTableSorted)
        }
        headerDirectory.setInt(GifHeaderDirectory.TAG_BITS_PER_PIXEL, bitsPerPixel)
        headerDirectory.setBoolean(GifHeaderDirectory.TAG_HAS_GLOBAL_COLOR_TABLE, hasGlobalColorTable)
        headerDirectory.setInt(GifHeaderDirectory.TAG_BACKGROUND_COLOR_INDEX, Int32(reader.getUInt8()))
        let aspectRatioByte = reader.getUInt8()
        if (aspectRatioByte != 0) {
            let pixelAspectRatio = (Float32(aspectRatioByte) + 15.0) / 64.0
            headerDirectory.setFloat(GifHeaderDirectory.TAG_PIXEL_ASPECT_RATIO, pixelAspectRatio)
        }
        return headerDirectory
    }

    private static func readGifExtensionBlock(reader: SequentialReader, metadata: Metadata): Unit {
        let extensionLabel = UInt32(reader.getInt8())
        let blockSizeBytes = reader.getUInt8()
        let blockStartPos = reader.getPosition()
        match (extensionLabel) {
            case 0x01 => 
                let plainTextBlock = readPlainTextBlock(reader, Int64(blockSizeBytes))
                if (let Some(v) <- plainTextBlock) {
                    metadata.addDirectory(v)
                }
            case 0xf9 => metadata.addDirectory(readControlBlock(reader))
            case 0xfe => metadata.addDirectory(readCommentBlock(reader, Int32(blockSizeBytes)))
            case 0xff => readApplicationExtensionBlock(reader, Int32(blockSizeBytes), metadata)
            case _ => metadata.addDirectory(ErrorDirectory("Unsupported GIF extension block with type ${BmpHeaderDescriptor.formatHex(Int64(extensionLabel),2)}."))
        }
        let skipCount = blockStartPos + Int64(blockSizeBytes) - reader.getPosition()
        if (skipCount > 0) {
            reader.skip(skipCount)
        }
    }

    private static func readPlainTextBlock(reader: SequentialReader, blockSizeBytes: Int64): ?Directory {
        if (blockSizeBytes != 12) {
            return ErrorDirectory("Invalid GIF plain text block size. Expected 12, got ${blockSizeBytes}.")
        }
        reader.skip(12)
        skipBlocks(reader)
        return None
    }

    private static func readCommentBlock(reader: SequentialReader, blockSizeBytes: Int32): GifCommentDirectory {
        let buffer = gatherBytes(reader, blockSizeBytes)
        return GifCommentDirectory(StringValue(buffer, Charsets.UTF8))
    }

    private static func readApplicationExtensionBlock(reader: SequentialReader, blockSizeBytes: Int32, metadata: Metadata): Unit {
        if (blockSizeBytes != 11) {
            metadata.addDirectory(ErrorDirectory("Invalid GIF application extension block size. Expected 11, got ${blockSizeBytes}."))
            return
        }
        let extensionType = reader.getString(blockSizeBytes, Charsets.UTF8)
        if (extensionType == "XMP DataXMP") {
            let xmpBytes = gatherBytes(reader)
            let xmpLengh = xmpBytes.size - 257
            if (xmpLengh > 0) {
                // XmpReader().extract(xmpBytes, 0, xmpBytes.size - 257, metadata, None)
            }
        } else {
            if (extensionType == "ICCRGBG1012") {
                let iccBytes = gatherBytes(reader, Int32(reader.getByte() & 0xff))
                if (iccBytes.size != 0) {
                    IccReader().extract(ByteArrayReader(iccBytes), metadata)
                }
            } else {
                if (extensionType == "NETSCAPE2.0") {
                    reader.skip(2)
                    let iterationCount = reader.getUInt16()
                    reader.skip(1)
                    let animationDirectory = GifAnimationDirectory()
                    animationDirectory.setInt(GifAnimationDirectory.TAG_ITERATION_COUNT, iterationCount)
                    metadata.addDirectory(animationDirectory)
                } else {
                    skipBlocks(reader)
                }
            }
        }
    }

    private static func readControlBlock(reader: SequentialReader): GifControlDirectory {
        let directory = GifControlDirectory()
        let packedFields = reader.getUInt8()
        directory.setObject(GifControlDirectory.TAG_DISPOSAL_METHOD, DisposalMethod.typeOf(Int32((packedFields >> 2) & 7)))
        directory.setBoolean(GifControlDirectory.TAG_USER_INPUT_FLAG, (packedFields & 2) >> 1 == 1)
        directory.setBoolean(GifControlDirectory.TAG_TRANSPARENT_COLOR_FLAG, (packedFields & 1) == 1)
        directory.setInt(GifControlDirectory.TAG_DELAY, reader.getUInt16())
        directory.setInt(GifControlDirectory.TAG_TRANSPARENT_COLOR_INDEX, Int32(reader.getUInt8()))
        reader.skip(1)
        return directory
    }

    private static func readImageBlock(reader: SequentialReader): GifImageDirectory {
        let imageDirectory = GifImageDirectory()
        imageDirectory.setInt(GifImageDirectory.TAG_LEFT, reader.getUInt16())
        imageDirectory.setInt(GifImageDirectory.TAG_TOP, reader.getUInt16())
        imageDirectory.setInt(GifImageDirectory.TAG_WIDTH, reader.getUInt16())
        imageDirectory.setInt(GifImageDirectory.TAG_HEIGHT, reader.getUInt16())
        let flags = reader.getByte()
        let hasColorTable = (flags >> 7) != 0
        let isInterlaced = (flags & 0x40) != 0
        imageDirectory.setBoolean(GifImageDirectory.TAG_HAS_LOCAL_COLOUR_TABLE, hasColorTable)
        imageDirectory.setBoolean(GifImageDirectory.TAG_IS_INTERLACED, isInterlaced)
        if (hasColorTable) {
            let isColorTableSorted = (flags & 0x20) != 0
            imageDirectory.setBoolean(GifImageDirectory.TAG_IS_COLOR_TABLE_SORTED, isColorTableSorted)
            let bitsPerPixel = Int32((flags & 0x7) + 1)
            imageDirectory.setInt(GifImageDirectory.TAG_LOCAL_COLOUR_TABLE_BITS_PER_PIXEL, bitsPerPixel)
            reader.skip(3 * (2 << (flags & 0x7)))
        }
        reader.getByte()
        return imageDirectory
    }

    private static func gatherBytes(reader: SequentialReader): Array<UInt8> {
        let bytes = ByteBuffer()
        let buffer = Array<UInt8>(257) { _ => 0 }
        while (true) {
            let b = reader.getByte()
            if (b == 0) {
                return bytes.bytes()
            }
            let bInt = b & 0xFF
            buffer[0] = b
            reader.getBytes(buffer, 1, Int32(bInt))
            bytes.write(buffer[0..Int64(bInt + 1)])
        }
        throw MetadataException("Invalid GIF image block. Should be 0 (end of block)")
    }

    private static func gatherBytes(reader: SequentialReader, firstLength: Int32): Array<UInt8> {
        let buffer = ByteBuffer()
        var length = firstLength
        while (length > 0) {
            buffer.write(reader.getBytes(length)[0..Int64(length)])
            length = Int32(reader.getByte() & 0xff)
        }
        return buffer.bytes()
    }

    private static func skipBlocks(reader: SequentialReader): Unit {
        while (true) {
            let length = Int64(reader.getUInt8())
            if (length == 0) {
                return
            }
            reader.skip(length)
        }
    }
}
