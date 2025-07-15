/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

/**
 * Obtains metadata from EPS files.
 *
 */
public class EpsMetadataReader {

    public static func readMetadata(file: File): Metadata {
        let metadata = Metadata()
        let stream: InputStream =  BufferedInputStream(file,file.length)
        try {
            EpsReader().extract(stream, metadata)
        } finally {
        }
        FileSystemMetadataReader().read(file, metadata)
        return metadata
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        let metadata = Metadata()
        EpsReader().extract(inputStream, metadata)
        return metadata
    }
}
