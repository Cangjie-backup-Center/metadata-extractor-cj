/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import metadata_extractor4cj.lang.SequentialByteArrayReader

public class PngChromaticities {

    private var _whitePointX: Int32
    private var _whitePointY: Int32
    private var _redX: Int32
    private var _redY: Int32
    private var _greenX: Int32
    private var _greenY: Int32
    private var _blueX: Int32
    private var _blueY: Int32

    public init(bytes: Array<Byte>) {
        if (bytes.size != 8 * 4) {
            throw PngProcessingException("Invalid number of bytes")
        }
        let reader = SequentialByteArrayReader(bytes)
        try {
            _whitePointX = reader.getInt32()
            _whitePointY = reader.getInt32()
            _redX = reader.getInt32()
            _redY = reader.getInt32()
            _greenX = reader.getInt32()
            _greenY = reader.getInt32()
            _blueX = reader.getInt32()
            _blueY = reader.getInt32()
        } catch (e: Exception) {
            throw PngProcessingException(e.toString())
        }
    }

    public func getWhitePointX(): Int32 {
        return _whitePointX
    }

    public func getWhitePointY(): Int32 {
        return _whitePointY
    }

    public func getRedX(): Int32 {
        return _redX
    }

    public func getRedY(): Int32 {
        return _redY
    }

    public func getGreenX(): Int32 {
        return _greenX
    }

    public func getGreenY(): Int32 {
        return _greenY
    }

    public func getBlueX(): Int32 {
        return _blueX
    }

    public func getBlueY(): Int32 {
        return _blueY
    }
}
