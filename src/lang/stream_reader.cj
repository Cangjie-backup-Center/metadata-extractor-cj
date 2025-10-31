/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.fs.*
import std.io.*
import std.convert.*


/**
 * 自定义流，skip仅适用Bytebuffer和File，其他类型不支持，具备磁盘随机读和内存零拷贝优点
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

    func skip(inputOri: InputStream, numToSkip: Int64): Int64 {
        if (numToSkip <= 0) {
            return 0
        }
        match (inputOri) {
            case input: ByteBuffer => 
                let remainingData = input.bytes().size
                if (remainingData <= 0) {
                    return 0
                }
                let actualSkip = min(numToSkip, remainingData)
                input.seek(SeekPosition.Current(actualSkip))
                return actualSkip
            
            case input: File => 
                let remainingData = input.length - input.position
                if (remainingData <= 0) {
                    return 0
                }
                let actualSkip = min(numToSkip, remainingData)
                input.seek(SeekPosition.Current(actualSkip))
                return actualSkip
            
            case _ => 
                return 0
        
        }
    }
}
