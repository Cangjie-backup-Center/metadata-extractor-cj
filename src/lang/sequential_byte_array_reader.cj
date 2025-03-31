/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


/**
 *
 * 
 */
public class SequentialByteArrayReader <: SequentialReader {
    public let _bytes: Array<UInt8>

    private var _index: Int32 = 0

    public override func getPosition(): Int64 {
        return Int64(_index)
    }

    public init(bytes: Array<UInt8>) {
        this(bytes, 0)
    }

    public init(bytes: Array<UInt8>, baseIndex: Int32) {
        super()
        _bytes = bytes
        _index = baseIndex
    }

    public override func getByte(): UInt8 {
        if (Int64(_index) >= _bytes.size) {
            throw EOFException("End of data reached.")
        }
        return _bytes[match (0) { case _ => _index++; Int64(_index - 1) }]
    }

    public override func getBytes(count: Int32): Array<UInt8> {
        if (Int64(_index + count) > _bytes.size) {
            throw EOFException("End of data reached.")
        }
        let bytes = Array<UInt8>(Int64(count)) { _ => 0 }
        _bytes.copyTo(bytes,Int64(_index),0,Int64(count))
        _index += count
        return bytes
    }

    public override func getBytes(buffer: Array<UInt8>, offset: Int32, count: Int32): Unit {
        if (Int64(_index + count) > _bytes.size) {
            throw EOFException("End of data reached.")
        }
        _bytes.copyTo(buffer,Int64(_index),Int64(offset),Int64(count))
        _index += count
    }

    public override func skip(n: Int64): Unit {
        if (n < 0) {
            throw IllegalArgumentException("n must be zero or greater.")
        }
        if (Int64(_index) + n > _bytes.size) {
            throw EOFException("End of data reached.")
        }
        _index = Int32(Int64(_index) + n)
    }

    public override func trySkip(n: Int64): Bool {
        if (n < 0) {
            throw IllegalArgumentException("n must be zero or greater.")
        }
        if (Int64(_index) + n > _bytes.size) {
            _index = Int32(_bytes.size)
            return false
        }
        _index = Int32(Int64(_index) + n)
        return true
    }

    public override func available(): Int32 {
        return Int32(_bytes.size - Int64(_index))
    }
}
