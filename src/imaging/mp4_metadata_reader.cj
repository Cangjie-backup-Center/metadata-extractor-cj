/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class Mp4MetadataReader {

    public static func readMetadata(file: File): Metadata {
        try{
            var metadata : Metadata = Metadata()
            Mp4Reader.extract(file, Mp4BoxHandler(metadata))
            FileSystemMetadataReader().read(file, metadata);
            return metadata
        }catch(e:Exception){
            throw MetadataException("metadata processing failed")
        }finally{
            file.close()
        }
    }

    public static func readMetadata(inputStream: ByteBuffer): Metadata {
        var metadata : Metadata = Metadata()
        Mp4Reader.extract(inputStream, Mp4BoxHandler(metadata))
        return metadata
    }
}
