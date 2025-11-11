/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


/**
 * Provides methods to read specific values from a byte array, with a consistent, checked exception structure for
 * issues.
 * <p>
 * By default, the reader operates with Motorola byte order (big endianness).  This can be changed by calling
 * <code>setMotorolaByteOrder(boolean)</code>.
 *
 * */
public class ByteArrayReader <: RandomAccessReader {
    private let _buffer: Array<UInt8>

    private let _baseOffset: Int32

    public init(buffer: Array<UInt8>) {
        this(buffer, 0)
    }

    public init(buffer: Array<UInt8>,baseOffset: Int32) {
        if (baseOffset < 0) {
            throw IllegalArgumentException("Must be zero or greater")
        }
        _buffer = buffer
        _baseOffset = baseOffset
    }

    public override func toUnshiftedOffset(localOffset: Int32): Int32 {
        return localOffset + _baseOffset
    }

    public override func getLength(): Int64 {
        return _buffer.size - Int64(_baseOffset)
    }

    public override func getByte(index: Int32): UInt8 {
        validateIndex(index, 1)
        return _buffer[Int64(index + _baseOffset)]
    }

    protected override func validateIndex(index: Int32, bytesRequested: Int32): Unit {
        if (!isValidIndex(index, bytesRequested)) {
            throw BufferBoundsException(toUnshiftedOffset(index), bytesRequested, _buffer.size)
        }
    }

    protected override func isValidIndex(index: Int32, bytesRequested: Int32): Bool {
        let totalLength = getLength()
        return bytesRequested >= 0 && index >= 0 && Int64(index) + Int64(bytesRequested) - 1 < totalLength
    }

    public override func getBytes(index: Int32,count: Int32): Array<UInt8> {
        validateIndex(index, count)
        let bytes = Array<UInt8>(Int64(count)) { _ => 0 }
        _buffer.copyTo(bytes,Int64(index + _baseOffset),0,Int64(count))
        return bytes
    }
}
