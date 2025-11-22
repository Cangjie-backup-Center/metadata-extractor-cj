/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

import charset4cj.charset.*

import std.collection.*
import std.fs.*
import std.io.*
import zlib4cj.*

import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import metadata_extractor4cj.metadata.file.*
import metadata_extractor4cj.metadata.icc.*

public class PngMetadataReader {

    private static var _latin1Encoding = Charsets.ISO_8859_2

    private static var _utf8Encoding = Charsets.UTF8

    private static var _desiredChunkTypes: HashSet<PngChunkType> = HashSet<PngChunkType>([ 
        PngChunkType.IHDR,
        PngChunkType.PLTE,
        PngChunkType.tRNS,
        PngChunkType.cHRM,
        PngChunkType.sRGB,
        PngChunkType.gAMA,
        PngChunkType.iCCP,
        PngChunkType.bKGD,
        PngChunkType.tEXt,
        PngChunkType.zTXt,
        PngChunkType.iTXt,
        PngChunkType.tIME,
        PngChunkType.pHYs,
        PngChunkType.sBIT,
        PngChunkType.eXIf
    ])

    public static func readMetadata(file: File): Metadata {
        try{
            var chunks = PngChunkReader().extract(StreamReader(file), _desiredChunkTypes)
            var metadata = Metadata()
            for (chunk in chunks) {
                try {
                    processChunk(metadata, chunk)
                } catch (e: Exception) {
                    metadata.addDirectory(ErrorDirectory("Exception reading PNG chunk: " + e.message))
                }
            }
            FileSystemMetadataReader().read(file, metadata)
            return metadata
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        }finally{
            file.close()
        }
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        var chunks = PngChunkReader().extract(StreamReader(inputStream), _desiredChunkTypes)
        var metadata = Metadata()
        for (chunk in chunks) {
            try {
                processChunk(metadata, chunk)
            } catch (e: Exception) {
                metadata.addDirectory(ErrorDirectory("Exception reading PNG chunk: " + e.message))
            }
        }

        return metadata
    }

    private static func processChunk(metadata: Metadata, chunk: PngChunk): Unit {
        var chunkType: PngChunkType = chunk.getType()
        var bytes: Array<Byte> = chunk.getBytes()

        if (chunkType.equals(PngChunkType.IHDR)) {
            var header = PngHeader(bytes)
            var directory = PngDirectory(PngChunkType.IHDR)
            directory.setInt(PngDirectory.TAG_IMAGE_WIDTH, header.getImageWidth())
            directory.setInt(PngDirectory.TAG_IMAGE_HEIGHT, header.getImageHeight())
            directory.setInt(PngDirectory.TAG_BITS_PER_SAMPLE, Int32(header.getBitsPerSample()))
            directory.setInt(PngDirectory.TAG_COLOR_TYPE, header.getColorType().getNumericValue())
            directory.setInt(PngDirectory.TAG_COMPRESSION_TYPE, Int32(header.getCompressionType() & 0xFF)) 
            directory.setInt(PngDirectory.TAG_FILTER_METHOD, Int32(header.getFilterMethod()))
            directory.setInt(PngDirectory.TAG_INTERLACE_METHOD, Int32(header.getInterlaceMethod()))
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.PLTE)) {
            var directory = PngDirectory(PngChunkType.PLTE)
            directory.setInt(PngDirectory.TAG_PALETTE_SIZE, Int32(bytes.size / 3))
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.tRNS)) {
            var directory = PngDirectory(PngChunkType.tRNS)
            directory.setInt(PngDirectory.TAG_PALETTE_HAS_TRANSPARENCY, 1)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.sRGB)) {
            var srgbRenderingIntent = Int64(bytes[0])
            var directory = PngDirectory(PngChunkType.sRGB)
            directory.setInt(PngDirectory.TAG_SRGB_RENDERING_INTENT, Int32(srgbRenderingIntent))
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.cHRM)) {
            var chromaticities = PngChromaticities(bytes)
            var directory = PngChromaticitiesDirectory()
            directory.setInt(PngChromaticitiesDirectory.TAG_WHITE_POINT_X, chromaticities.getWhitePointX())
            directory.setInt(PngChromaticitiesDirectory.TAG_WHITE_POINT_Y, chromaticities.getWhitePointY())
            directory.setInt(PngChromaticitiesDirectory.TAG_RED_X, chromaticities.getRedX())
            directory.setInt(PngChromaticitiesDirectory.TAG_RED_Y, chromaticities.getRedY())
            directory.setInt(PngChromaticitiesDirectory.TAG_GREEN_X, chromaticities.getGreenX())
            directory.setInt(PngChromaticitiesDirectory.TAG_GREEN_Y, chromaticities.getGreenY())
            directory.setInt(PngChromaticitiesDirectory.TAG_BLUE_X, chromaticities.getBlueX())
            directory.setInt(PngChromaticitiesDirectory.TAG_BLUE_Y, chromaticities.getBlueY())
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.gAMA)) {
            var gammaInt = ByteConvert.toInt64BigEndian(bytes)
            SequentialByteArrayReader(bytes).getInt32()
            var directory = PngDirectory(PngChunkType.gAMA)
            directory.setDouble(PngDirectory.TAG_GAMMA, Float64(gammaInt) / 100000.0)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.iCCP)) {
            var reader = SequentialByteArrayReader(bytes)

            var profileNameBytes = reader.getNullTerminatedBytes(79 + 1, false)
            var directory = PngDirectory(PngChunkType.iCCP)
            directory.setStringValue(PngDirectory.TAG_ICC_PROFILE_NAME, StringValue(profileNameBytes, _latin1Encoding))
            let compressionMethod = reader.getInt8()
            if (compressionMethod == 0) {
                var bytesLeft = bytes.size - (profileNameBytes.size + 1 + 1)
                var compressedProfile = reader.getBytes(Int32(bytesLeft))
                let result: ArrayList<UInt8> = ArrayList.of(Zlib.uncompress(compressedProfile, wrap:ZlibType.ZLIB))
                let byteBuffer = ByteBuffer()
                byteBuffer.write(result.toArray())
                var inflateStream = BufferedInputStream(byteBuffer)
                try {
                    IccReader().extract(RandomAccessStreamReader(inflateStream), metadata, directory)
                } catch(e: Exception) {
                    directory.addError("Exception decompressing PNG iCCP chunk : ${e.message}")
                    metadata.addDirectory(directory)
                } finally{
                }
            } else {
                directory.addError("Invalid compression method value")
            }
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.bKGD)) {
            var directory = PngDirectory(PngChunkType.bKGD)
            directory.setByteArray(PngDirectory.TAG_BACKGROUND_COLOR, bytes)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.tEXt)) {
            var reader = SequentialByteArrayReader(bytes)

            var keywordsv = reader.getNullTerminatedStringValue(79 + 1, _latin1Encoding, false)
            var keyword = keywordsv.toString()
            let bytesLeft = bytes.size - (keywordsv.getBytes().size + 1);

            var value = reader.getNullTerminatedStringValue(Int32(bytesLeft), _latin1Encoding, false)
            var textPairs = ArrayList<KeyValuePair>()
            textPairs.add(KeyValuePair(keyword, value))
            var directory = PngDirectory(PngChunkType.tEXt)
            directory.setObject(PngDirectory.TAG_TEXTUAL_DATA, textPairs)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.zTXt)) {
            var reader = SequentialByteArrayReader(bytes);

            var keywordsv = reader.getNullTerminatedStringValue(79 + 1, _latin1Encoding, false)
            var keyword = keywordsv.toString()
            var compressionMethod = reader.getInt8()

            var bytesLeft = bytes.size - (keywordsv.getBytes().size + 1 + 1)
            var textBytes = Array<Byte>()
            if (compressionMethod == 0) {
                try {
                    textBytes = StreamUtil.readAllBytes(ByteBuffer(bytes[bytes.size - bytesLeft..(bytes.size - bytesLeft+bytesLeft)]))
                } catch(zex: Exception) {
                    var directory = PngDirectory(PngChunkType.zTXt)
                    directory.addError("Exception decompressing PNG zTXt chunk with keyword \"${keyword}\": ${zex.message}")
                    metadata.addDirectory(directory)
                }
            } else {
                var directory = PngDirectory(PngChunkType.zTXt)
                directory.addError("Invalid compression method value")
                metadata.addDirectory(directory)
            }
            if (textBytes.size > 0) {
                var textPairs =  ArrayList<KeyValuePair>()
                textPairs.add(KeyValuePair(keyword, StringValue(textBytes, _latin1Encoding)))
                var directory = PngDirectory(PngChunkType.zTXt)
                directory.setObject(PngDirectory.TAG_TEXTUAL_DATA, textPairs)
                metadata.addDirectory(directory)
                
            }
        } else if (chunkType.equals(PngChunkType.iTXt)) {
            var reader = SequentialByteArrayReader(bytes)

            var keywordsv = reader.getNullTerminatedStringValue(79 + 1, _utf8Encoding, false)
            var keyword = keywordsv.toString()
            var compressionFlag = reader.getInt8()
            var compressionMethod = reader.getInt8()
            var languageTagBytes = reader.getNullTerminatedBytes(Int32(bytes.size), false)
            var translatedKeywordBytes = reader.getNullTerminatedBytes(Int32(bytes.size), false)

            var bytesLeft = bytes.size - (keywordsv.getBytes().size + 1 + 1 + 1 + languageTagBytes.size + 1 + translatedKeywordBytes.size + 1)
            var textBytes = Array<Byte>()
            if (compressionFlag == 0) {
                textBytes = reader.getNullTerminatedBytes(Int32(bytesLeft), false)
            } else if (compressionFlag == 1) {
                if (compressionMethod == 0) {
                    try {
                        textBytes = StreamUtil.readAllBytes(ByteBuffer(bytes[bytes.size - bytesLeft..(bytes.size - bytesLeft+bytesLeft)]))
                    } catch(zex: Exception) {
                        var directory = PngDirectory(PngChunkType.iTXt)
                        directory.addError("Exception decompressing PNG iTXt chunk with keyword \"${keyword}\": ${zex.message}")
                        metadata.addDirectory(directory)
                    }
                } else {
                    var directory = PngDirectory(PngChunkType.iTXt)
                    directory.addError("Invalid compression method value")
                    metadata.addDirectory(directory)
                }
            } else {
                var directory = PngDirectory(PngChunkType.iTXt)
                directory.addError("Invalid compression flag value")
                metadata.addDirectory(directory)
            }

            if (textBytes.size > 0) {
                if (keyword == "XML:com.adobe.xmp") {
                    XmpReader().extract(textBytes, metadata)
                } else {
                    var textPairs = ArrayList<KeyValuePair>()
                    textPairs.add(KeyValuePair(keyword, StringValue(textBytes, _utf8Encoding)))
                    var directory =  PngDirectory(PngChunkType.iTXt)
                    directory.setObject(PngDirectory.TAG_TEXTUAL_DATA, textPairs)
                    metadata.addDirectory(directory)
                }
            }
        } else if (chunkType.equals(PngChunkType.tIME)) {
            var reader =  SequentialByteArrayReader(bytes)
            let year = Int32(reader.getUInt16())
            let month = Int32(reader.getUInt8())
            let day = Int32(reader.getUInt8())
            let hour = Int32(reader.getUInt8())
            let minute = Int32(reader.getUInt8())
            let second = Int32(reader.getUInt8())
            var directory = PngDirectory(PngChunkType.tIME)
            if (DateUtil.isValidDate(year, month - 1, day) && DateUtil.isValidTime(hour, minute, second)) {
                var dateString = "${year}:${month}:${day} ${hour}:${minute}:${second}"
                directory.setString(PngDirectory.TAG_LAST_MODIFICATION_TIME, dateString)
            } else {
                directory.addError(
                    "PNG tIME data describes an invalid date/time: year=${year} month=${month} day=${day} hour=${hour} minute=${minute} second=${second}")
            }
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.pHYs)) {
            var reader = SequentialByteArrayReader(bytes)
            let pixelsPerUnitX = reader.getInt32()
            let pixelsPerUnitY = reader.getInt32()
            let unitSpecifier = Int32(reader.getInt8())
            var directory = PngDirectory(PngChunkType.pHYs)
            directory.setInt(PngDirectory.TAG_PIXELS_PER_UNIT_X, pixelsPerUnitX)
            directory.setInt(PngDirectory.TAG_PIXELS_PER_UNIT_Y, pixelsPerUnitY)
            directory.setInt(PngDirectory.TAG_UNIT_SPECIFIER, unitSpecifier)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.sBIT)) {
            var directory = PngDirectory(PngChunkType.sBIT)
            directory.setByteArray(PngDirectory.TAG_SIGNIFICANT_BITS, bytes)
            metadata.addDirectory(directory)
        } else if (chunkType.equals(PngChunkType.eXIf)) {
            try {

            } catch (ex: Exception) {
                var directory = PngDirectory(PngChunkType.eXIf)
                directory.addError(ex.message)
                metadata.addDirectory(directory)
            } catch (ex: Exception) {
                var directory = PngDirectory(PngChunkType.eXIf)
                directory.addError(ex.message)
                metadata.addDirectory(directory)
            }
        }
    }
}