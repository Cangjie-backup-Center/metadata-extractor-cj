/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


/**
 * Obtains metadata from RAF (Fujifilm camera raw) image files.
 *
 * @author TSGames https://github.com/TSGames
 */
public class RafMetadataReader {
    public static func readMetadata(file: File): Metadata {
        let dataArray:Array<Byte> = readToEnd(file)
       let inputStream:ByteBuffer = ByteBuffer(dataArray)
        let metadata: Metadata
        try {
            metadata = readMetadata(inputStream)
        } finally {
        }
        FileSystemMetadataReader().read(file, metadata)
        return metadata
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        
        let data = Array<UInt8>(512) { _ => 0 }
        let bytesRead = inputStream.read(data)
        if (bytesRead == -1) {
            throw IOException("Stream is empty")
        }
        inputStream.seek(SeekPosition.Begin(0))
        for (i in 0..bytesRead - 2) {
             // Look for the first three bytes of a JPEG encoded file
            if (data[i] == 0xff && 
                data[i + 1] == 0xd8 && 
                data[i + 2] == 0xff) {
                let bytesSkipped = inputStream.seek(SeekPosition.Current(i))
                if (bytesSkipped != i) {
                    throw IOException("Skipping stream bytes failed")
                }
                break
            }
        }
        return JpegMetadataReader.readMetadata(inputStream)
    }

    private init() {
        throw Exception("Not intended for instantiation")
    }
}
