/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang

/**
 * 
 */
public class RandomAccessStreamReader <: RandomAccessReader {
    public static let DEFAULT_CHUNK_LENGTH:Int32 = 2 * 1024

    private let _stream: InputStream

    private let _chunkLength: Int32

    private let _chunks = ArrayList<Array<UInt8>>()

    private var _isStreamFinished: Bool = false

    private var _streamLength: Int64 = 0

    public init(stream: InputStream) {
        this(stream, DEFAULT_CHUNK_LENGTH, -1)
    }

    public init(stream: InputStream, chunkLength: Int32) {
        this(stream, chunkLength, -1)
    }

    init(stream: InputStream, chunkLength: Int32, streamLength: Int64) {
        super()
        if (chunkLength <= 0) {
            throw IllegalArgumentException("chunkLength must be greater than zero")
        }
        _chunkLength = chunkLength
        _stream = stream
        _streamLength = streamLength
    }

    public override func getLength(): Int64 {
        if (_streamLength == -1) {
            return _streamLength
        }
        isValidIndex(Int32.Max, 1)
        if (!_isStreamFinished) {
            throw AssertException()
        }
        return _streamLength
    }

    protected override func validateIndex(index: Int32, bytesRequested: Int32): Unit {
        if (index < 0) {
            throw BufferBoundsException("Attempt to read from buffer using a negative index (${index})")
        } else {
            if (bytesRequested < 0) {
                throw BufferBoundsException("Number of requested bytes must be zero or greater")
            } else {
                if (Int64(index) + Int64(bytesRequested) - 1 > Int64.Max) {
                    throw BufferBoundsException("Number of requested bytes summed with starting index exceed maximum range of signed 32 bit integers (requested index: ${index}, requested count: ${bytesRequested})")
                }
            }
        }
        if (!isValidIndex(index, bytesRequested)) {
            if (!_isStreamFinished) {
                throw AssertException()
            }
            throw BufferBoundsException(index, bytesRequested, _streamLength)
        }
    }

    protected override func isValidIndex(index: Int32, bytesRequested: Int32): Bool {
        if (index < 0 || bytesRequested < 0) {
            return false
        }
        let endIndexLong = Int64(index) + Int64(bytesRequested) - 1
        if (endIndexLong > Int64.Max) {
            return false
        }
        let endIndex = Int32(endIndexLong)
        if (_isStreamFinished) {
            return Int64(endIndex) < _streamLength
        }
        let chunkIndex = endIndex / _chunkLength
        while (Int64(chunkIndex) >= _chunks.size) {
            if (!_isStreamFinished) {
                var chunk = Array<UInt8>(Int64(_chunkLength)) { _ => 0 }
                var totalBytesRead:Int32 = 0
                while (!_isStreamFinished && totalBytesRead != _chunkLength) {
                    var a = chunk.slice(Int64(totalBytesRead),Int64(_chunkLength - totalBytesRead))
                    var bytesRead = 0
                    try{
                        bytesRead = _stream.read(a)
                    }catch(e:Exception){
                        println("e.message = ${e.message}")
                    }
                    if (bytesRead <= 0) {
                        _isStreamFinished = true
                        let observedStreamLength = _chunks.size * Int64(_chunkLength) + Int64(totalBytesRead)
                        if (_streamLength == -1) {
                            _streamLength = observedStreamLength
                        } else {
                            if (_streamLength != observedStreamLength) {
                                if (!false) {
                                    throw AssertException()
                                }
                            }
                        }
                        if (Int64(endIndex) >= _streamLength) {
                            _chunks.add(chunk)
                            return false
                        }
                    } else {
                        totalBytesRead = Int32(Int64(totalBytesRead) + bytesRead)
                    }
                }
                _chunks.add(chunk)
            }
        }
        return true
    }

    public override func toUnshiftedOffset(localOffset: Int32): Int32 {
        return localOffset
    }

    public override func getByte(index: Int32): UInt8 {
        if (!(index >= 0)) {
            throw AssertException()
        }
        let chunkIndex = index / _chunkLength
        let innerIndex = index % _chunkLength
        let chunk = _chunks[Int64(chunkIndex)]
        return chunk[Int64(innerIndex)]
    }

    public override func getBytes(index: Int32,count: Int32): Array<UInt8> {
        validateIndex(index, count)
        let bytes = Array<UInt8>(Int64(count)) { _ => 0 }
        var remaining : Int32 = count
        var fromIndex : Int32 = index
        var toIndex : Int32 = 0
        while (remaining != 0) {
            let fromChunkIndex = fromIndex / _chunkLength
            let fromInnerIndex = fromIndex % _chunkLength
            let length = min(remaining, _chunkLength - fromInnerIndex)
            let chunk = _chunks[Int64(fromChunkIndex)]
            chunk.copyTo(bytes,Int64(fromInnerIndex),Int64(toIndex),Int64(length))
            remaining -= length
            fromIndex += length
            toIndex += length
        }
        return bytes
    }

    private let GeneratedLockObject = Monitor()

    public func getMonitor(): Monitor { return GeneratedLockObject }
}
