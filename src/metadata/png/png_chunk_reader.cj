/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import std.collection.*
import metadata_extractor4cj.lang.SequentialReader

public class PngChunkReader {

    private static let PNG_SIGNATURE_BYTES: Array<Byte> = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]

    public func extract(reader: SequentialReader, desiredChunkTypes: Set<PngChunkType>):ArrayList<PngChunk> {
        reader.setMotorolaByteOrder(true); 

        if (PNG_SIGNATURE_BYTES != reader.getBytes(Int32(PNG_SIGNATURE_BYTES.size))) {
            throw PngProcessingException("PNG signature mismatch");
        }

        var seenImageHeader: Bool = false
        var seenImageTrailer: Bool = false

        var chunks: ArrayList<PngChunk> = ArrayList<PngChunk>()
        var seenChunkTypes: HashSet<PngChunkType> = HashSet<PngChunkType>()

        while (!seenImageTrailer) {

            var chunkDataLength: Int32 = reader.getInt32()

            if (chunkDataLength < 0) {
                throw PngProcessingException("PNG chunk length exceeds maximum")
            }
            var chunkType = PngChunkType(reader.getBytes(4))

            var willStoreChunk: Bool = desiredChunkTypes.isEmpty() || desiredChunkTypes.contains(chunkType)

            var chunkData: Array<Byte>
            if (willStoreChunk) {
                chunkData = reader.getBytes(chunkDataLength)
            } else {
                chunkData = Array<Byte>()
                reader.skip(Int64(chunkDataLength))
            }

            reader.skip(4)

            if (willStoreChunk && seenChunkTypes.contains(chunkType) && !chunkType.areMultipleAllowed()) {
                throw PngProcessingException("Observed multiple instances of PNG chunk '${chunkType.toString()}', for which multiples are not allowed")
            }

            if (chunkType.equals(PngChunkType.IHDR)) {
                seenImageHeader = true
            } else if (!seenImageHeader) {
                throw PngProcessingException("First chunk should be '${PngChunkType.IHDR.toString()}', but '${chunkType.toString()}' was observed")
            }

            if (chunkType.equals(PngChunkType.IEND)) {
                seenImageTrailer = true
            }

            if (willStoreChunk) {
                chunks.add(PngChunk(chunkType, chunkData))
            }

            seenChunkTypes.add(chunkType)
        }
        return chunks
    }
}