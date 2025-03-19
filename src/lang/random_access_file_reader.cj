/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


/**
 * Provides methods to read specific values from a {@link RandomAccessFile}, with a consistent, checked exception structure for
 * issues.
 *
 * 
 * */
public class RandomAccessFileReader <: RandomAccessReader {
    private let _file: File

    private let _length: Int64

    private var _currentIndex: Int32 = 0

    private let _baseOffset: Int32

    public init(file: File) {
        this(file, 0)
    }

    public init(file: File,baseOffset: Int32) {
        super()
        _file = file
        _baseOffset = baseOffset
        _length = Int64(_file.length)
    }

    public override func toUnshiftedOffset(localOffset: Int32): Int32 {
        return localOffset + _baseOffset
    }

    public override func getLength(): Int64 {
        return _length
    }

    public override func getByte(index: Int32): UInt8 {
        if (index != _currentIndex) {
            seek(index)
        }
        let bytes = Array<UInt8>(1) { _ => 0 }
        let b = _file.read(bytes)
        if (b <= 0) {
            throw BufferBoundsException("Unexpected end of file encountered.")
        }
        if (!(Int64(bytes[0]) <= 0xff)) {
            throw AssertException()
        }
        _currentIndex++
        return UInt8(bytes[0])
    }

    public override func getBytes(index: Int32,count: Int32): Array<UInt8> {
        validateIndex(index, count)
        if (index != _currentIndex) {
            seek(index)
        }
        let bytes = Array<UInt8>(Int64(count)) { _ => 0 }
        let bytesRead = _file.read(bytes)
        _currentIndex += Int32(bytesRead)
        if (Int32(bytesRead) != count) {
            throw BufferBoundsException("Unexpected end of file encountered.")
        }
        return bytes
    }

    private func seek(index: Int32): Unit {
        if (index == _currentIndex) {
            return
        }
        _file.seek(Begin(Int64(index)))
        _currentIndex = index
    }

    public override func isValidIndex(index: Int32, bytesRequested: Int32): Bool {
        return bytesRequested >= 0 && index >= 0 && Int64(index) + Int64(bytesRequested) - 1 < _length
    }

    public override func validateIndex(index: Int32, bytesRequested: Int32): Unit {
        if (!isValidIndex(index, bytesRequested)) {
            throw BufferBoundsException(index, bytesRequested, _length)
        }
    }

    private let GeneratedLockObject = Monitor()

    public func getMonitor(): Monitor { return GeneratedLockObject }
}
