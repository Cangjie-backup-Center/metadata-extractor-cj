/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import metadata_extractor4cj.lang.SequentialByteArrayReader

public class PngHeader {

    private var _imageWidth: Int32
    private var _imageHeight: Int32
    private var _bitsPerSample: Byte

    private var _colorType: PngColorType
    private var _compressionType: Byte
    private var _filterMethod: Byte
    private var _interlaceMethod: Byte

    public init(bytes: Array<Byte>) {
        if (bytes.size != 13) {
            throw PngProcessingException("PNG header chunk must have 13 data bytes")
        }
        var reader = SequentialByteArrayReader(bytes)
        try {
            _imageWidth = reader.getInt32()
            _imageHeight = reader.getInt32()
            _bitsPerSample = reader.getInt8()
            let colorTypeNumber = reader.getInt8()
            _colorType = PngColorType.fromNumericValue(Int32(colorTypeNumber))
            _compressionType = reader.getInt8()
            _filterMethod = reader.getInt8()
            _interlaceMethod = reader.getInt8()
        } catch (e: Exception) {
       
            throw PngProcessingException(e.message)
        }
    }

    public func getImageWidth(): Int32 {
        return _imageWidth
    }

    public func getImageHeight(): Int32 {
        return _imageHeight
    }

    public func getBitsPerSample(): Byte {
        return _bitsPerSample
    }

    public func getColorType(): PngColorType {
        return _colorType
    }

    public func getCompressionType(): Byte {
        return _compressionType
    }
    
    public func getFilterMethod(): Byte {
        return _filterMethod
    }

    public func getInterlaceMethod(): Byte {
        return _interlaceMethod
    }

    public func toString(): String {
        return "PngHeader{imageWidth=${_imageWidth}, imageHeight=${_imageHeight}, bitsPerSample=${_bitsPerSample}, colorType=${_colorType.getDescription()}, compressionType=${_compressionType}, filterMethod=${_filterMethod}, interlaceMethod=${_interlaceMethod}"
    }
    
}