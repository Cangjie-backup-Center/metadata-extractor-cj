/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import metadata_extractor4cj.tools.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*

public abstract class SequentialReader {

    private var _isMotorolaByteOrder = true

    public func getPosition(): Int64

    public func getByte(): UInt8

    public func getBytes(count: Int32): Array<UInt8>

    /**
     * Gets the next byte in the sequence.
     *
     * @return The read byte value
     */
    public func getBytes(buffer: Array<UInt8>,offset: Int32,count: Int32): Unit

    /**
     * Skips forward in the sequence. If the sequence ends, an {@link EOFException} is thrown.
     *
     * @param n the number of byte to skip. Must be zero or greater.
     * @throws EOFException the end of the sequence is reached.
     * @throws IOException an error occurred reading from the underlying source.
     */
    public func skip(n: Int64): Unit

    /**
     * Skips forward in the sequence, returning a boolean indicating whether the skip succeeded, or whether the sequence ended.
     *
     * @param n the number of byte to skip. Must be zero or greater.
     * @return a boolean indicating whether the skip succeeded, or whether the sequence ended.
     * @throws IOException an error occurred reading from the underlying source.
     */
    public func trySkip(n: Int64): Bool

    /**
     * Returns an estimate of the number of bytes that can be read (or skipped
     * over) from this {@link SequentialReader} without blocking by the next
     * invocation of a method for this input stream. A single read or skip of
     * this many bytes will not block, but may read or skip fewer bytes.
     * <p>
     * Note that while some implementations of {@link SequentialReader} like
     * {@link SequentialByteArrayReader} will return the total remaining number
     * of bytes in the stream, others will not. It is never correct to use the
     * return value of this method to allocate a buffer intended to hold all
     * data in this stream.
     *
     * @return an estimate of the number of bytes that can be read (or skipped
     *         over) from this {@link SequentialReader} without blocking or
     *         {@code 0} when it reaches the end of the input stream.
     */
    public func available(): Int32

    /**
     * Sets the endianness of this reader.
     * <ul>
     * <li><code>true</code> for Motorola (or big) endianness (also known as network byte order), with MSB before LSB.</li>
     * <li><code>false</code> for Intel (or little) endianness, with LSB before MSB.</li>
     * </ul>
     *
     * @param motorolaByteOrder <code>true</code> for Motorola/big endianness, <code>false</code> for Intel/little endian
     */
    public func setMotorolaByteOrder(motorolaByteOrder: Bool): Unit {
        _isMotorolaByteOrder = motorolaByteOrder
    }

    /**
     * Gets the endianness of this reader.
     * <ul>
     * <li><code>true</code> for Motorola (or big) endianness (also known as network byte order), with MSB before LSB.</li>
     * <li><code>false</code> for Intel (or little) endianness, with LSB before MSB.</li>
     * </ul>
     */
    public func isMotorolaByteOrder(): Bool {
        return _isMotorolaByteOrder
    }

    /**
     * Returns an unsigned 8-bit int calculated from the next byte of the sequence.
     *
     * @return the 8 bit int value, between 0 and 255
     */
    public func getUInt8(): Int16 {
        return Int16(getByte() & 0xFF)
    }

    /**
     * Returns a signed 8-bit int calculated from the next byte the sequence.
     *
     * @return the 8 bit int value, between 0x00 and 0xFF
     */
    public func getInt8(): UInt8 {
        return getByte()
    }

    /**
     * Returns an unsigned 16-bit int calculated from the next two bytes of the sequence.
     *
     * @return the 16 bit int value, between 0x0000 and 0xFFFF
     */
    public func getUInt16(): Int32 {
        if (_isMotorolaByteOrder) {
            return Int32(getByte()) << 8 & 0xFF00 | Int32(getByte()) & 0xFF
        } else {
            return Int32(getByte()) & 0xFF | Int32(getByte()) << 8 & 0xFF00     
        }
    }

    /**
     * Returns a signed 16-bit int calculated from two bytes of data (MSB, LSB).
     *
     * @return the 16 bit int value, between 0x0000 and 0xFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request
     */
    @OverflowWrapping
    public func getInt16(): Int16 {
        if (_isMotorolaByteOrder) {
            return Int16(((Int64(getByte()) << 8 & 65280) | (Int64(getByte()) & 255)))
        } else {
            return Int16(((Int64(getByte()) & 255) | (Int64(getByte()) << 8 & 65280)))
        }
    }

    /**
     * Get a 32-bit unsigned integer from the buffer, returning it as a long.
     *
     * @return the unsigned 32-bit int value as a long, between 0x00000000 and 0xFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request
     */
    public func getUInt32(): Int64 {
        if (_isMotorolaByteOrder) {
            return Int64(getByte()) << 24 & 0xFF000000 | 
                Int64(getByte()) << 16 & 0xFF0000 | 
                Int64(getByte()) << 8 & 0xFF00 | 
                Int64(getByte()) & 0xFF
        } else {
            return Int64(getByte()) & 0xFF | 
            Int64(getByte()) << 8 & 0xFF00 | 
            Int64(getByte()) << 16 & 0xFF0000 | 
            Int64(getByte()) << 24 & 0xFF000000
        }
    }

    /**
     * Returns a signed 32-bit integer from four bytes of data.
     *
     * @return the signed 32 bit int value, between 0x00000000 and 0xFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request
     */
    public func getInt32(): Int32 {
        if (_isMotorolaByteOrder) {
            return (Int32(getByte()) << 24 & -16777216) | (Int32(getByte()) << 16 & 16711680) | (Int32(getByte()) << 8 & 65280) | (Int32(getByte()) & 255)
        } else {
            return (Int32(getByte()) & 255) | (Int32(getByte()) << 8 & 65280) | (Int32(getByte()) << 16 & 16711680) | (Int32(getByte()) << 24 & -16777216)
        }
    }

    /**
     * Get a signed 64-bit integer from the buffer.
     *
     * @return the 64 bit int value, between 0x0000000000000000 and 0xFFFFFFFFFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request
     */
    public func getInt64(): Int64 {
        if (_isMotorolaByteOrder) {
            return (Int64(getByte()) << 56 & -72057594037927936) | (Int64(getByte()) << 48 & 281474976691592) | (Int64(getByte()) << 40 & -72057594037927936) | (Int64(getByte()) << 32 & 281474976691592) | (Int64(getByte()) << 24 & -16777216) | (Int64(getByte()) << 16 & 65280) | (Int64(getByte()) << 8 & -16777216) | (Int64(getByte()) & 255)
        } else {
            return (Int64(getByte()) & 255) | (Int64(getByte()) << 8 & -16777216) | (Int64(getByte()) << 16 & 65280) | (Int64(getByte()) << 24 & -16777216) | (Int64(getByte()) << 32 & 281474976691592) | (Int64(getByte()) << 40 & -72057594037927936) | (Int64(getByte()) << 48 & 281474976691592) | (Int64(getByte()) << 56 & -72057594037927936)
        }
    }

    /**
     * Gets a s15.16 fixed point float from the buffer.
     * <p>
     * This particular fixed point encoding has one sign bit, 15 numerator bits and 16 denominator bits.
     *
     * @return the floating point value
     * @throws IOException the buffer does not contain enough bytes to service the request
     */
    public func getS15Fixed16(): Float32 {
        if (_isMotorolaByteOrder) {
            let res = Float32((Int64(getByte()) & 0xFF) << 8 | (Int64(getByte()) & 0xFF))
            let d = (Int64(getByte()) & 0xFF) << 8 | (Int64(getByte()) & 0xFF)
            return Float32(Float64(res) + Float64(d) / 65536.0)
        } else {
            let d = (Int64(getByte()) & 0xFF) | (Int64(getByte()) & 0xFF) << 8
            let res = Float32((Int64(getByte()) & 0xFF) | (Int64(getByte()) & 0xFF) << 8)
            return Float32(Float64(res) + Float64(d) / 65536.0)
        }
    }

    public func getFloat32(): Float32 {
        return Float32.fromBits(UInt32(getInt32()))
    }

    public func getDouble64(): Float64 {
        return Float64.fromBits(UInt64(getInt64()))
    }

    public func getString(bytesRequested: Int32): String {
        return unsafe { String.fromUtf8Unchecked(getBytes(bytesRequested)) }
    }

    public func getString(bytesRequested: Int32, charset: String): String {
        let bytes = getBytes(bytesRequested)
        try {
            return OtherUtil.bytes2StringByChartSet(bytes, Charsets.forName(charset).getOrThrow())
        } catch (e: UnsupportedEncodingException) {
            return String.fromUtf8(bytes)
        }
    }

    public func getString(bytesRequested: Int32, charset: Charset): String {
        let bytes = getBytes(bytesRequested)
        return OtherUtil.bytes2StringByChartSet(bytes, charset)
    }

    public func getStringValue(bytesRequested: Int32, charset: Charset): StringValue {
        return StringValue(getBytes(bytesRequested), charset)
    }

    public func getNullTerminatedString(maxLengthBytes: Int32, charset: Charset, moveToMaxLength: Bool): String {
        return getNullTerminatedStringValue(maxLengthBytes, charset,moveToMaxLength).toString()
    }

    public func getNullTerminatedStringValue(maxLengthBytes: Int32, charset: Charset, moveToMaxLength: Bool): StringValue {
        let bytes = getNullTerminatedBytes(maxLengthBytes, moveToMaxLength)
        return StringValue(bytes, charset)
    }

    public func getNullTerminatedBytes(maxLengthBytes: Int32, moveToMaxLength: Bool): Array<UInt8> {
        var buffer:Array<UInt8>
        var length:Int64 = 0
        if(moveToMaxLength){
            buffer = getBytes(maxLengthBytes)
            while(length < buffer.size && buffer[length] != 0) {
                length++
            }
        }else{
            buffer = Array<UInt8>(Int64(maxLengthBytes)) { _ => 0 }
            while(length < Int64(maxLengthBytes)) {
                let src = getByte()
                if (src == 0) {
                    break
                }
                buffer[length] = src
                length++
            }
        }

        if (length == Int64(maxLengthBytes)) {
            return buffer
        }
        let bytes = Array<UInt8>(length) { _ => 0 }
        if (length > 0) {
            buffer.copyTo(bytes,0,0,length)
        }
        return bytes
    }
}


