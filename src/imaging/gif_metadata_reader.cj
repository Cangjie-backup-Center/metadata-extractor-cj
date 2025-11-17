/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class GifMetadataReader {

    public static func readMetadata(file: File): Metadata {
        try{
            let metadata = Metadata()
            GifReader().extract(StreamReader(file), metadata)
            FileSystemMetadataReader().read(file, metadata)
            return metadata
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        }finally{
            file.close()
        }
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        let metadata = Metadata()
        GifReader().extract(StreamReader(inputStream), metadata)
        return metadata
    }
}
