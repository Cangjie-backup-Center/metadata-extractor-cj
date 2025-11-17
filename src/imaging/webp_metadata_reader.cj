/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging

public class WebpMetadataReader {

    public static func readMetadata(file: File): Metadata {
        try{
            let metadata = Metadata()
            RiffReader().processRiff(StreamReader(file), WebpRiffHandler(metadata))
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
        RiffReader().processRiff(StreamReader(inputStream), WebpRiffHandler(metadata))
        return metadata
    }
}
