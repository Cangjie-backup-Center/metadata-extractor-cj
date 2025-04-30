/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.bmp

import metadata_extractor4cj.metadata.icc.*

public open class BmpReader {

    public static let BITMAP: Int32 = 0x4D42

    public static let OS2_BITMAP_ARRAY: Int32 = 0x4142

    public static let OS2_ICON: Int32 = 0x4349

    public static let OS2_COLOR_ICON: Int32 = 0x4943

    public static let OS2_COLOR_POINTER: Int32 = 0x5043

    public static let OS2_POINTER: Int32 = 0x5450

    public func extract(reader: SequentialReader, metadata: Metadata): Unit {
        reader.setMotorolaByteOrder(false)
        readFileHeader(reader, metadata, true)
    }

    protected func readFileHeader(reader: SequentialReader, metadata: Metadata, allowArray: Bool): Unit {
        var magicNumber: Int32 = 0
        try {
            magicNumber = reader.getUInt16()
        } catch (e: IOException) {
            metadata.addDirectory(ErrorDirectory("Couldn\'t determine bitmap type: " + e.message))
            return
        }
        var directory: ?BmpHeaderDirectory = None
        try {
            match (magicNumber) {
                case 0x4142 =>
                    if (!allowArray) {
                        addError("Invalid bitmap file - nested arrays not allowed", metadata)
                        return
                    }
                    reader.skip(4)
                    let nextHeaderOffset = reader.getUInt32()
                    reader.skip(2 + 2)
                    readFileHeader(reader, metadata, false)
                    if (nextHeaderOffset == 0) {
                        return
                    }
                    if (reader.getPosition() > nextHeaderOffset) {
                        addError("Invalid next header offset", metadata)
                        return
                    }
                    reader.skip(nextHeaderOffset - reader.getPosition())
                    readFileHeader(reader, metadata, true)
                case 0x4D42 | 0x4349 | 0x4943 | 0x5043 | 0x5450 =>
                    directory = BmpHeaderDirectory()
                    metadata.addDirectory(directory.getOrThrow())
                    directory.getOrThrow().setInt(BmpHeaderDirectory.TAG_BITMAP_TYPE, magicNumber)
                    reader.skip(4 + 2 + 2 + 4)
                    readBitmapHeader(reader, directory.getOrThrow(), metadata)
                case _ =>
                    metadata.addDirectory(ErrorDirectory("Invalid BMP magic number 0x" + magicNumber.format("x")))
                    return
            }
        } catch (e: IOException) {
            if (directory.isNone()) {
                addError("Unable to read BMP file header", metadata)
            } else {
                directory.getOrThrow().addError("Unable to read BMP file header")
            }
        }
    }

    protected func readBitmapHeader(reader: SequentialReader, directory: BmpHeaderDirectory, metadata: Metadata): Unit {
        try {
            let bitmapType: Int32 = directory.getInt(BmpHeaderDirectory.TAG_BITMAP_TYPE)
            let headerOffset: Int64 = reader.getPosition()
            let headerSize: Int32 = reader.getInt32()
            directory.setInt(BmpHeaderDirectory.TAG_HEADER_SIZE, headerSize)
            if (headerSize == 12 && bitmapType == BITMAP) {
                directory.setInt(BmpHeaderDirectory.TAG_IMAGE_WIDTH, Int32(reader.getInt16()))
                directory.setInt(BmpHeaderDirectory.TAG_IMAGE_HEIGHT, Int32(reader.getInt16()))
                directory.setInt(BmpHeaderDirectory.TAG_COLOUR_PLANES, reader.getUInt16())
                directory.setInt(BmpHeaderDirectory.TAG_BITS_PER_PIXEL, reader.getUInt16())
            } else {
                if (headerSize == 12) {
                    directory.setInt(BmpHeaderDirectory.TAG_IMAGE_WIDTH, reader.getUInt16())
                    directory.setInt(BmpHeaderDirectory.TAG_IMAGE_HEIGHT, reader.getUInt16())
                    directory.setInt(BmpHeaderDirectory.TAG_COLOUR_PLANES, reader.getUInt16())
                    directory.setInt(BmpHeaderDirectory.TAG_BITS_PER_PIXEL, reader.getUInt16())
                } else {
                    if (headerSize == 16 || headerSize == 64) {
                        directory.setInt(BmpHeaderDirectory.TAG_IMAGE_WIDTH, reader.getInt32())
                        directory.setInt(BmpHeaderDirectory.TAG_IMAGE_HEIGHT, reader.getInt32())
                        directory.setInt(BmpHeaderDirectory.TAG_COLOUR_PLANES, reader.getUInt16())
                        directory.setInt(BmpHeaderDirectory.TAG_BITS_PER_PIXEL, reader.getUInt16())
                        if (headerSize > 16) {
                            directory.setInt(BmpHeaderDirectory.TAG_COMPRESSION, reader.getInt32())
                            reader.skip(4)
                            directory.setInt(BmpHeaderDirectory.TAG_X_PIXELS_PER_METER, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_Y_PIXELS_PER_METER, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_PALETTE_COLOUR_COUNT, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_IMPORTANT_COLOUR_COUNT, reader.getInt32())
                            reader.skip(2 + 2 + 2)
                            directory.setInt(BmpHeaderDirectory.TAG_RENDERING, reader.getUInt16())
                            reader.skip(4 + 4)
                            directory.setInt(BmpHeaderDirectory.TAG_COLOR_ENCODING, reader.getInt32())
                            reader.skip(4)
                        }
                    } else {
                        if (headerSize == 40 || headerSize == 52 || headerSize == 56 || headerSize == 108 || headerSize == 124) {
                            directory.setInt(BmpHeaderDirectory.TAG_IMAGE_WIDTH, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_IMAGE_HEIGHT, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_COLOUR_PLANES, reader.getUInt16())
                            directory.setInt(BmpHeaderDirectory.TAG_BITS_PER_PIXEL, reader.getUInt16())
                            directory.setInt(BmpHeaderDirectory.TAG_COMPRESSION, reader.getInt32())
                            reader.skip(4)
                            directory.setInt(BmpHeaderDirectory.TAG_X_PIXELS_PER_METER, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_Y_PIXELS_PER_METER, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_PALETTE_COLOUR_COUNT, reader.getInt32())
                            directory.setInt(BmpHeaderDirectory.TAG_IMPORTANT_COLOUR_COUNT, reader.getInt32())
                            if (headerSize == 40) {
                                return
                            }
                            directory.setLong(BmpHeaderDirectory.TAG_RED_MASK, reader.getUInt32())
                            directory.setLong(BmpHeaderDirectory.TAG_GREEN_MASK, reader.getUInt32())
                            directory.setLong(BmpHeaderDirectory.TAG_BLUE_MASK, reader.getUInt32())
                            if (headerSize == 52) {
                                return
                            }
                            directory.setLong(BmpHeaderDirectory.TAG_ALPHA_MASK, reader.getUInt32())
                            if (headerSize == 56) {
                                return
                            }
                            let csType = reader.getUInt32()
                            directory.setLong(BmpHeaderDirectory.TAG_COLOR_SPACE_TYPE, csType)
                            reader.skip(36)
                            directory.setLong(BmpHeaderDirectory.TAG_GAMMA_RED, reader.getUInt32())
                            directory.setLong(BmpHeaderDirectory.TAG_GAMMA_GREEN, reader.getUInt32())
                            directory.setLong(BmpHeaderDirectory.TAG_GAMMA_BLUE, reader.getUInt32())
                            if (headerSize == 108) {
                                return
                            }
                            directory.setInt(BmpHeaderDirectory.TAG_INTENT, reader.getInt32())
                            if (csType == ColorSpaceType.PROFILE_EMBEDDED.getValue() || csType == ColorSpaceType.PROFILE_LINKED.getValue()) {
                                let profileOffset = reader.getUInt32()
                                let profileSize = reader.getInt32()
                                if (profileSize < 0) {
                                    directory.addError("Invalid profile size " + profileSize.toString())
                                    return
                                }
                                if (reader.getPosition() > headerOffset + profileOffset) {
                                    directory.addError("Invalid profile data offset " + (headerOffset + profileOffset).format("#x"))
                                    return
                                }
                                reader.skip(headerOffset + profileOffset - reader.getPosition())
                                if (csType == ColorSpaceType.PROFILE_LINKED.getValue()) {
                                    directory.setString(BmpHeaderDirectory.TAG_LINKED_PROFILE, reader.getNullTerminatedString(profileSize, Charsets.WINDOWS_1252,false))
                                } else {
                                    let randomAccessReader = ByteArrayReader(reader.getBytes(profileSize))
                                    IccReader().extract(randomAccessReader, metadata, directory)
                                }
                            } else {
                                reader.skip(4 + 4 + 4)
                            }
                        } else {
                            directory.addError("Unexpected DIB header size: " + "${headerSize}")
                        }
                    }
                }
            }
        } catch (e: IOException) {
            directory.addError("Unable to read BMP header")
        } catch (e: MetadataException) {
            directory.addError("Internal error")
        }
    }

    protected func addError(errorMessage: String, metadata: Metadata): Unit {
        var directory = metadata.getFirstDirectoryOfType("ErrorDirectory")
        if (directory.isNone()) {
            metadata.addDirectory(ErrorDirectory(errorMessage))
        } else {
            directory.getOrThrow().addError(errorMessage)
        }
    }
}
