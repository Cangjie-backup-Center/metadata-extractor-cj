/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang

public abstract class RandomAccessReader {

    private var _isMotorolaByteOrder = true

    public func toUnshiftedOffset(index: Int32): Int32

    public func getByte(index: Int32): UInt8

    public func getBytes(index: Int32,count: Int32): Array<UInt8>

    /**
     * Ensures that the buffered bytes extend to cover the specified index. If not, an attempt is made
     * to read to that point.
     * <p>
     * If the stream ends before the point is reached, a {@link BufferBoundsException} is raised.
     *
     * @param index the index from which the required bytes starts
     * @param bytesRequested the number of bytes which are required
     * @throws IOException if the stream ends before the required number of bytes are acquired
     */
    protected func validateIndex(index: Int32, bytesRequested: Int32): Unit

    protected func isValidIndex(index: Int32, bytesRequested: Int32): Bool

    /**
     * Returns the length of the data source in bytes.
     * <p>
     * This is a simple operation for implementations (such as {@link RandomAccessFileReader} and
     * {@link ByteArrayReader}) that have the entire data source available.
     * <p>
     * Users of this method must be aware that sequentially accessed implementations such as
     * {@link RandomAccessStreamReader} will have to read and buffer the entire data source in
     * order to determine the length.
     *
     * @return the length of the data source, in bytes.
     */
    public func getLength(): Int64

    /**
     * Sets the endianness of this reader.
     * <ul>
     * <li><code>true</code> for Motorola (or big) endianness (also known as network byte order), with MSB before LSB.</li>
     * <li><code>false</code> for Intel (or little) endianness, with LSB before MSB.</li>
     * </ul>
     *
     * @param motorolaByteOrder <code>true</code> for Motorola/big endian, <code>false</code> for Intel/little endian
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
     * Gets whether a bit at a specific index is set or not.
     *
     * @param index the number of bits at which to test
     * @return true if the bit is set, otherwise false
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getBit(index: Int32): Bool {
        let byteIndex = index / 8
        let bitIndex = index % 8
        validateIndex(byteIndex, 1)
        let b = getByte(byteIndex)
        return ((b >> bitIndex) & 1) == 1
    }

    /**
     * Returns an unsigned 8-bit int calculated from one byte of data at the specified index.
     *
     * @param index position within the data buffer to read byte
     * @return the 8 bit int value, between 0 and 255
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getUInt8(index: Int32): Int16 {
        validateIndex(index, 1)
        return Int16(Int64(getByte(index)) & 0xFF)
    }

    /**
     * Returns a signed 8-bit int calculated from one byte of data at the specified index.
     *
     * @param index position within the data buffer to read byte
     * @return the 8 bit int value, between 0x00 and 0xFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getInt8(index: Int32): UInt8 {
        validateIndex(index, 1)
        return getByte(index)
    }

    /**
     * Returns an unsigned 16-bit int calculated from two bytes of data at the specified index.
     *
     * @param index position within the data buffer to read first byte
     * @return the 16 bit int value, between 0x0000 and 0xFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getUInt16(index: Int32): Int32 {
        validateIndex(index, 2)
        if (_isMotorolaByteOrder) {
            return (Int32(getByte(index)) << 8 & 0xFF00) | (Int32(getByte(index + 1)) & 0xFF)
        } else {
            return (Int32(getByte(index + 1)) << 8 & 0xFF00) | (Int32(getByte(index)) & 0xFF)
        }
    }

    /**
     * Returns a signed 16-bit int calculated from two bytes of data at the specified index (MSB, LSB).
     *
     * @param index position within the data buffer to read first byte
     * @return the 16 bit int value, between 0x0000 and 0xFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getInt16(index: Int32): Int16 {
        validateIndex(index, 2)
        if (_isMotorolaByteOrder) {
            return Int16((Int64(getByte(index)) << 8 & 0xFF00) | (Int64(getByte(index + 1)) & 0xFF))
        } else {
            return Int16((Int64(getByte(index + 1)) << 8 & 0xFF00) | (Int64(getByte(index)) & 0xFF))
        }
    }

    /**
     * Get a 24-bit unsigned integer from the buffer, returning it as an int.
     *
     * @param index position within the data buffer to read first byte
     * @return the unsigned 24-bit int value as a long, between 0x00000000 and 0x00FFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getInt24(index: Int32): Int32 {
        validateIndex(index, 3)
        if (_isMotorolaByteOrder) {
            return (Int32(getByte(index)) << 16 & 0xFF0000) |  // 第1字节 → 24~17位
               (Int32(getByte(index + 1)) << 8 & 0xFF00) |   // 第2字节 → 16~9位
               (Int32(getByte(index + 2)) & 0xFF)            // 第3字节 → 8~0位
        } else {
            return (Int32(getByte(index + 2)) << 16 & 0xFF0000) |  // 第3字节 → 24~17位
               (Int32(getByte(index + 1)) << 8 & 0xFF00) |   // 第2字节 → 16~9位
               (Int32(getByte(index)) & 0xFF)                // 第1字节 → 8~0位（修正：将 index+2 改为 index）
        }
    }

    /**
     * Get a 32-bit unsigned integer from the buffer, returning it as a long.
     *
     * @param index position within the data buffer to read first byte
     * @return the unsigned 32-bit int value as a long, between 0x00000000 and 0xFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getUInt32(index: Int32): Int64 {
        validateIndex(index, 4)
        if (_isMotorolaByteOrder) {
            return (Int64(getByte(index)) << 24 & 0xFF000000) | (Int64(getByte(index + 1)) << 16 & 0xFF0000) | (Int64(getByte(index + 2)) << 8 & 0xFF00) | (Int64(getByte(index + 3)) & 0xFF)
        } else {
            return (Int64(getByte(index + 3)) << 24 & 0xFF000000) | (Int64(getByte(index + 2)) << 16 & 0xFF0000) | (Int64(getByte(index + 1)) << 8 & 0xFF00) | (Int64(getByte(index)) & 0xFF)
        }
    }

    /**
     * Returns a signed 32-bit integer from four bytes of data at the specified index the buffer.
     *
     * @param index position within the data buffer to read first byte
     * @return the signed 32 bit int value, between 0x00000000 and 0xFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getInt32(index: Int32): Int32 {
        validateIndex(index, 4)
        if (_isMotorolaByteOrder) {
            // Motorola - MSB first (big endian)
            var b0 = Int32(getByte(index    ))
            var b1 = Int32(getByte(index + 1))
            var b2 = Int32(getByte(index + 2))
            var b3 = Int32(getByte(index + 3))
            return (b0 << 24) | ((b1 & 0xFF) << 16) | ((b2 & 0xFF) << 8) | (b3 & 0xFF)
        } else {
            // Intel ordering - LSB first (little endian)
            var b0 = Int32(getByte(index    ))
            var b1 = Int32(getByte(index + 1))
            var b2 = Int32(getByte(index + 2))
            var b3 = Int32(getByte(index + 3))
            return ((b3 & 0xFF) << 24) | ((b2 & 0xFF) << 16) | ((b1 & 0xFF) << 8) | b0
        }
    }

    /**
     * Get a signed 64-bit integer from the buffer.
     *
     * @param index position within the data buffer to read first byte
     * @return the 64 bit int value, between 0x0000000000000000 and 0xFFFFFFFFFFFFFFFF
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    @OverflowWrapping
    public func getInt64(index: Int32): Int64 {
                validateIndex(index, 8);

        if (_isMotorolaByteOrder) {
            // Motorola - MSB first
            return  
                    getUnsignedByte(index) << 56 |
                    getUnsignedByte(index+1) << 48 |
                    getUnsignedByte(index+2) << 40 |
                    getUnsignedByte(index+3) << 32 |
                    getUnsignedByte(index+4) << 24 |
                    getUnsignedByte(index+5) << 16 |
                    getUnsignedByte(index+6) << 8 |
                    getUnsignedByte(index+7)  
        } else {
            // Intel ordering - LSB first
            return 
                    getUnsignedByte(index+7) << 56 |
                    getUnsignedByte(index+6) << 48 |
                    getUnsignedByte(index+5) << 40 |
                    getUnsignedByte(index+4) << 32 |
                    getUnsignedByte(index+3) << 24 |
                    getUnsignedByte(index+2) << 16 |
                    getUnsignedByte(index+1) << 8 |
                    getUnsignedByte(index)  
        }
    }

    private func getUnsignedByte(index:Int32):Int64{
        return Int64(getByte(index)) & 0xFF
    }

    /**
     * Gets a s15.16 fixed point float from the buffer.
     * <p>
     * This particular fixed point encoding has one sign bit, 15 numerator bits and 16 denominator bits.
     *
     * @return the floating point value
     * @throws IOException the buffer does not contain enough bytes to service the request, or index is negative
     */
    public func getS15Fixed16(index: Int32): Float32 {
        validateIndex(index, 4)
        if (_isMotorolaByteOrder) {
            let res = Float32((Int64(getByte(index)) & 0xFF) << 8 | (Int64(getByte(index + 1)) & 0xFF))
            let d =  (Int64(getByte(index + 2)) & 0xFF) << 8 | (Int64(getByte(index + 3)) & 0xFF)
            return res + Float32(d) / 65536.0
        } else {
            let res = Float32((Int64(getByte(index + 3)) & 0xFF) << 8 | (Int64(getByte(index + 2)) & 0xFF))
            let d =  (Int64(getByte(index + 1)) & 0xFF) << 8 | (Int64(getByte(index)) & 0xFF)
            return res + Float32(d) / 65536.0
        }
    }

    public func getFloat32(index: Int32): Float32 {
        return Float32.fromBits(UInt32(getInt32(index)))
    }

    public func getDouble64(index: Int32): Float64 {
        return Float64.fromBits(UInt64(getInt64(index)))
    }

    public func getStringValue(index: Int32,bytesRequested: Int32,charset: Charset): StringValue {
        return StringValue(getBytes(index, bytesRequested), charset)
    }

    public func getString(index: Int32,bytesRequested: Int32,charset: Charset): String {
        return OtherUtil.bytes2StringByChartSet(getBytes(index, bytesRequested), charset)
    }

     public func getString(index: Int32,bytesRequested: Int32): String {
        return String.fromUtf8(getBytes(index, bytesRequested))
    }

     public func getNullTerminatedString(index: Int32,maxLengthBytes: Int32): String {
        return String.fromUtf8(getNullTerminatedBytes(index, maxLengthBytes))
    }

    public func getNullTerminatedString(index: Int32,maxLengthBytes: Int32, charset:Charset): String {
        return OtherUtil.bytes2StringByChartSet(getNullTerminatedBytes(index, maxLengthBytes), charset)
    }

    public func getNullTerminatedStringValue(index:Int32, maxLengthBytes:Int32, charset:Charset):StringValue{
        let bytes = getNullTerminatedBytes(index,maxLengthBytes)
        return StringValue(bytes, charset)
    }

    public func getNullTerminatedBytes(index:Int32,maxLengthBytes: Int32): Array<UInt8> {
        let buffer = getBytes(index, maxLengthBytes)
        var length = 0
        while (length < buffer.size && buffer[length] != 0){
            length++
        }
        if (length == Int64(maxLengthBytes)) {
            return buffer
        }
        let bytes = Array<UInt8>(Int64(length)) { _ => 0 }
        if (length > 0) {
            buffer.copyTo(bytes,0,0,length)
        }
        return bytes
    }

}
