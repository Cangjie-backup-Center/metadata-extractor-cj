/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class QuickTimeMetadataReader {

    public static func readMetadata(file: File): Metadata {
       let dataArray:Array<Byte> = readToEnd(file)
       let inputStream:ByteBuffer = ByteBuffer(dataArray)
        try {
            let metadata = readMetadata(inputStream)
            return metadata
        } finally {
            
        }
    }

    public static func readMetadata(inputStream: InputStream): Metadata {
        let metadata = Metadata()
        QuickTimeReader.extract(inputStream, QuickTimeAtomHandler(metadata))
        return metadata
    }
}
