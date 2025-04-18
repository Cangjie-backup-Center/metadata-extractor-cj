/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.riff

public class RiffReader {

    public func processRiff(reader: SequentialReader, handler: RiffHandler): Unit {

        reader.setMotorolaByteOrder(false)
        let fileFourCC: String = reader.getString(4)

        if (fileFourCC != ("RIFF")) {
            throw RiffProcessingException("Invalid RIFF header: " + fileFourCC)
        }
        let fileSize: Int32 = reader.getInt32()
        var sizeLeft = fileSize

        let identifier = reader.getString(4)
        sizeLeft -= 4

        if (!handler.shouldAcceptRiffIdentifier(identifier)) {
            return
        }
        processChunks(reader, sizeLeft, handler)

    }

    private func processChunks(reader: SequentialReader, sectionSize: Int32, handler: RiffHandler): Unit {

        try {
            while (reader.getPosition() < Int64(sectionSize)) {
                let fourCC: String = String.fromUtf8(reader.getBytes(4))
                let size = reader.getInt32()
                if (size <= 0) {
                    handler.addError("Invalid chunk size: ${size}")
                }
                if (fourCC == "LIST" || fourCC == "RIFF") {
                    let listName = String.fromUtf8(reader.getBytes(4))
                    if (size < 4) {
                        handler.addError("Chunk size too small.")
                    } else {
                        if (handler.shouldAcceptList(listName)) {
                            processChunks(reader, size - 4, handler)
                        } else {
                            reader.skip(Int64(size) - 4)
                        }
                    }
                } else if (fourCC == "IDIT") {
                    // Avi DateTimeOriginal
                    if (size < 2) {
                        handler.addError("Chunk size too small.")
                    } else {
                        handler.processChunk(fourCC, reader.getBytes(size - 2))
                        reader.skip(2) // ?0A 00?
                    }
                } else {
                    if (handler.shouldAcceptChunk(fourCC)) {
                        // TODO is it feasible to avoid copying the chunk here, and to pass the sequential reader to the handler?
                        handler.processChunk(fourCC, reader.getBytes(size))
                    } else {
                        reader.skip(Int64(size))
                    }
                    // Bytes read must be even - skip one if not
                    if ((size & 1) == 1) {
                        reader.skip(1)
                    }
                }
            }
        } catch (e: Exception) {
            handler.addError(e.message)
        }
    }


}