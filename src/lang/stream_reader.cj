/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.fs.*
import std.io.*
import std.convert.*


/**
 *
 * 
 */
public class StreamReader <: SequentialReader {
    public let _stream: InputStream

    private var _pos = 0

    public override func getPosition(): Int64 {
        return this._pos
    }

    public init(stream: InputStream) {
        super()
        _stream = stream
        _pos = 0
    }

    public override func getByte(): UInt8 {
        let bytes = Array<UInt8>(1) { _ => 0 }
        let value = _stream.read(bytes)
        if (value == -1) {
            throw EOFException("End of data reached.")
        }else{
            this._pos++
            return bytes[0]
        }
    }

    public override func getBytes(count: Int32): Array<UInt8> {
        try {
            let bytes = Array<UInt8>(Int64(count)) { _ => 0 }
            getBytes(bytes, 0, count)
            return bytes
        } catch (e: OutOfMemoryError) {
            throw EOFException("End of data reached.")
        }
    }

    public override func getBytes(buffer: Array<UInt8>, offset: Int32, count: Int32): Unit {
        var totalBytesRead:Int32 = 0
        while (totalBytesRead != count) {
            let bytesRead = _stream.read(buffer.slice(Int64(offset + totalBytesRead),Int64(count - totalBytesRead)))
            if (bytesRead <= 0) {
                throw EOFException("End of data reached.")
            }
            totalBytesRead = totalBytesRead + Int32(bytesRead)
            if (!(totalBytesRead <= count)) {
                throw Exception()
            }
        }
        _pos += Int64(totalBytesRead)
    }

    public override func skip(n: Int64): Unit {
        if (n < 0) {
            throw IllegalArgumentException("n must be zero or greater.")
        }
        let skippedCount = skipInternal(n)
        if (skippedCount != n) {
            throw Exception("Unable to skip. Requested ${n} bytes but only ${skippedCount} remained.")
        }
    }

    public override func trySkip(n: Int64): Bool {
        if (n < 0) {
            throw IllegalArgumentException("n must be zero or greater.") 
        }
        return skipInternal(n) == n
    }

    public override func available(): Int32 {
        try {
            if(let Some(i) <- (_stream as Seekable)){
                return Int32(i.remainLength)
            }else{
                return 0
            }
        } catch (e: IOException) {
            return 0
        }
    }

    private func skipInternal(n: Int64): Int64 {
        var skippedTotal = 0
        while (skippedTotal != n) {
            let skipped = skip(_stream, n - skippedTotal)
            skippedTotal += skipped
            if (skipped == 0) {
                break
            }
        }
        this._pos += skippedTotal
        return skippedTotal
    }

    func skip(input: InputStream, numToSkip: Int64): Int64 {
        let skipArr = Array<UInt8>(8192, repeat: 0)
        var readed = 0
        if (numToSkip > 8192) {
            for (_ in 0..numToSkip/8192) {
                let read = input.read(skipArr)
                if (read < 8192) {
                    return read + readed
                }
                readed += read
            }
            let size = numToSkip - 8192 * (numToSkip/8192)
            if (size == 0) {
                return readed
            }
            return readed + input.read(skipArr[0..size])
        } else if (numToSkip <= 0) {
            return numToSkip
        }
        return input.read(skipArr[0..numToSkip])
    }
}
