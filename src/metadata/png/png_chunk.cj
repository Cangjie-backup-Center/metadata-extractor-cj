/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

public class PngChunk {

    private var _chunkType: PngChunkType

    private var _bytes: Array<Byte>

    public init(chunkType: PngChunkType, bytes: Array<Byte>) {
        _chunkType = chunkType
        _bytes = bytes
    }

    public func getType(): PngChunkType {
        return _chunkType
    }

    public func getBytes(): Array<Byte> {
        return _bytes
    }
    
}