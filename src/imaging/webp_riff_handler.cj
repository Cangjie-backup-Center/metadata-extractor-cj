/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class WebpRiffHandler <: RiffHandler {
    private let _metadata: Metadata

    public init(metadata: Metadata) {
        _metadata = metadata
    }

    public func shouldAcceptRiffIdentifier(identifier: String): Bool {
        return identifier == WebpDirectory.FORMAT
    }

    public func shouldAcceptChunk(fourCC: String): Bool {
        return fourCC == WebpDirectory.CHUNK_VP8X || fourCC == WebpDirectory.CHUNK_VP8L || fourCC == WebpDirectory.CHUNK_VP8 || fourCC == WebpDirectory.CHUNK_EXIF || fourCC == WebpDirectory.CHUNK_ICCP || fourCC == WebpDirectory.CHUNK_XMP
    }

    public override func shouldAcceptList(fourCC: String): Bool {
        _ = fourCC
        return false
    }

    public func processChunk(fourCC: String, payload: Array<UInt8>): Unit {
        let directory = WebpDirectory()
        if (fourCC == WebpDirectory.CHUNK_EXIF) {
            let reader = if (ExifReader.startsWithJpegExifPreamble(payload)) { 
                ByteArrayReader(payload, Int32(ExifReader.JPEG_SEGMENT_PREAMBLE.size))
            } else { 
                ByteArrayReader(payload) 
            }
            ExifReader().extract(reader, _metadata)
        } else { 
            if (fourCC == WebpDirectory.CHUNK_ICCP) {
                IccReader().extract(ByteArrayReader(payload), _metadata)
            } else {
                if (fourCC == WebpDirectory.CHUNK_XMP) {
                    XmpReader().extract(payload, _metadata)
                } else {
                    if (fourCC == WebpDirectory.CHUNK_VP8X && payload.size == 10) {
                        let reader = ByteArrayReader(payload)
                        reader.setMotorolaByteOrder(false)
                        try {
                            let isAnimation = reader.getBit(1)
                            let hasAlpha = reader.getBit(4)
                            let widthMinusOne = reader.getInt24(4)
                            let heightMinusOne = reader.getInt24(7)
                            directory.setInt(WebpDirectory.TAG_IMAGE_WIDTH, widthMinusOne + 1)
                            directory.setInt(WebpDirectory.TAG_IMAGE_HEIGHT, heightMinusOne + 1)
                            directory.setBoolean(WebpDirectory.TAG_HAS_ALPHA, hasAlpha)
                            directory.setBoolean(WebpDirectory.TAG_IS_ANIMATION, isAnimation)
                            _metadata.addDirectory(directory)
                        } catch (e: Exception) {
                            directory.addError(e.message)
                        }
                    } else {
                        if (fourCC == WebpDirectory.CHUNK_VP8L && payload.size > 4) {
                            let reader = ByteArrayReader(payload)
                            reader.setMotorolaByteOrder(false)
                            try {
                                if (reader.getInt8(0) != 0x2F) {
                                    return
                                }
                                let b1 = reader.getUInt8(1)
                                let b2 = reader.getUInt8(2)
                                let b3 = reader.getUInt8(3)
                                let b4 = reader.getUInt8(4)
                                let widthMinusOne = Int32((b2 & 0x3F) << 8 | b1)
                                let heightMinusOne = Int32((b4 & 0x0F) << 10 | b3 << 2 | (b2 & 0xC0) >> 6)
                                directory.setInt(WebpDirectory.TAG_IMAGE_WIDTH, widthMinusOne + 1)
                                directory.setInt(WebpDirectory.TAG_IMAGE_HEIGHT, heightMinusOne + 1)
                                _metadata.addDirectory(directory)
                            } catch (e: Exception) {
                                directory.addError(e.message)
                            }
                        } else {
                            if (fourCC == WebpDirectory.CHUNK_VP8 && payload.size > 9) {
                                let reader = ByteArrayReader(payload)
                                reader.setMotorolaByteOrder(false)
                                try {
                                    if ((reader.getUInt8(3)) != 0x9D || (reader.getUInt8(4)) != 0x01 || (reader.getUInt8(5)) != 0x2A) {
                                        return
                                    }
                                    let width = reader.getUInt16(6)
                                    let height = reader.getUInt16(8)
                                    directory.setInt(WebpDirectory.TAG_IMAGE_WIDTH, width)
                                    directory.setInt(WebpDirectory.TAG_IMAGE_HEIGHT, height)
                                    _metadata.addDirectory(directory)
                                } catch (ex: Exception) {
                                    directory.addError(ex.message)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public override func addError(message: String): Unit {
        let directory = WebpDirectory()
        directory.addError(message)
        _metadata.addDirectory(directory)
    }
}
