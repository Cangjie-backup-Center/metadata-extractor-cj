/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * Obtains metadata from Photoshop's PSD files.
 *
 */
public class PsdMetadataReader {

    public static func readMetadata(file: File): Metadata {
        let inputStream: InputStream =  BufferedInputStream(file,file.length)
        try {
            let metadata = readMetadata(inputStream)
            FileSystemMetadataReader().read(file,metadata)
            return metadata
        } finally {
            file.close()
        }
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        let metadata = Metadata()
        PsdReader().extract(StreamReader(inputStream), metadata)
        return metadata
    }
}
