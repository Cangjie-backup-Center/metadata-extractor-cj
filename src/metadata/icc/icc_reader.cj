/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.icc
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.metadata.jpeg.*
import metadata_extractor4cj.tools.*
import metadata_extractor4cj.lang.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*


public class IccReader <: JpegSegmentMetadataReader & MetadataReader {

    public static let JPEG_SEGMENT_PREAMBLE:String = "ICC_PROFILE"

    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        return [JpegSegmentType.APP2]
    }

    public func readJpegSegments(segments: Iterable<Array<UInt8>>, metadata: Metadata, segmentType: JpegSegmentType): Unit {
        if (segmentType.toString() != JpegSegmentType.APP2.toString()) {
            return; // 非目标类型，直接返回，不处理
        }
        let preambleLength = Int64(JPEG_SEGMENT_PREAMBLE.size)
        var buffer: Array<UInt8> = Array<UInt8>()
        for (segmentBytes in segments) {
            if (segmentBytes.size < preambleLength || JPEG_SEGMENT_PREAMBLE !=String.fromUtf8(segmentBytes[0..preambleLength])) {
                continue
            }
            if (buffer.isEmpty()) {
                buffer = Array<UInt8>(segmentBytes.size - 14) { _ => 0 }
                segmentBytes.copyTo(buffer, 14, 0, segmentBytes.size - 14)
            } else {
                let newBuffer = Array<UInt8>(buffer.size + segmentBytes.size - 14) { _ => 0 }
                buffer.copyTo(newBuffer, 0, 0, buffer.size)
                segmentBytes.copyTo(newBuffer, 14, buffer.size, segmentBytes.size - 14)
                buffer = newBuffer
            }
        }
        if (!buffer.isEmpty()) {
            extract(ByteArrayReader(buffer), metadata)
        }
    }

    public func extract(reader: RandomAccessReader, metadata: Metadata): Unit {
        extract(reader, metadata, None)
    }

    public func extract(reader: RandomAccessReader, metadata: Metadata, parentDirectory: ?Directory): Unit {
        let directory = IccDirectory()
        if (let Some(v) <- parentDirectory) {
            directory.setParent(v)
        }
        try {
            let profileByteCount = reader.getInt32(IccDirectory.TAG_PROFILE_BYTE_COUNT)
            directory.setInt(IccDirectory.TAG_PROFILE_BYTE_COUNT, profileByteCount)
            set4ByteString(directory, IccDirectory.TAG_CMM_TYPE, reader)
            setInt32(directory, IccDirectory.TAG_PROFILE_VERSION, reader)
            set4ByteString(directory, IccDirectory.TAG_PROFILE_CLASS, reader)
            set4ByteString(directory, IccDirectory.TAG_COLOR_SPACE, reader)
            set4ByteString(directory, IccDirectory.TAG_PROFILE_CONNECTION_SPACE, reader)
            setDate(directory, IccDirectory.TAG_PROFILE_DATETIME, reader)
            set4ByteString(directory, IccDirectory.TAG_SIGNATURE, reader)
            set4ByteString(directory, IccDirectory.TAG_PLATFORM, reader)
            setInt32(directory, IccDirectory.TAG_CMM_FLAGS, reader)
            set4ByteString(directory, IccDirectory.TAG_DEVICE_MAKE, reader)
            let temp = reader.getInt32(IccDirectory.TAG_DEVICE_MODEL)
            if (temp != 0) {
                if (temp <= 0x20202020) {
                    directory.setInt(IccDirectory.TAG_DEVICE_MODEL, temp)
                } else {
                    directory.setString(IccDirectory.TAG_DEVICE_MODEL, getStringFromInt32(temp))
                }
            }
            setInt32(directory, IccDirectory.TAG_RENDERING_INTENT, reader)
            setInt64(directory, IccDirectory.TAG_DEVICE_ATTR, reader)
            let xyz: Array<Float32> = [
                reader.getS15Fixed16(IccDirectory.TAG_XYZ_VALUES), 
                reader.getS15Fixed16(IccDirectory.TAG_XYZ_VALUES + 4), 
                reader.getS15Fixed16(IccDirectory.TAG_XYZ_VALUES + 8)]
            directory.setObject(IccDirectory.TAG_XYZ_VALUES, xyz)
            let tagCount = reader.getInt32(IccDirectory.TAG_TAG_COUNT)
            directory.setInt(IccDirectory.TAG_TAG_COUNT, tagCount)
            for (i in 0..tagCount) {
                let pos = IccDirectory.TAG_TAG_COUNT + 4 + (i * 12)
                let tagType = reader.getInt32(pos)
                let tagPtr = reader.getInt32(pos + 4)
                let tagLen = reader.getInt32(pos + 8)
                let b = reader.getBytes(tagPtr,tagLen) 
                directory.setByteArray(tagType, b)
            }
        } catch (ex: Exception) {
            directory.addError("Exception reading ICC profile: " + ex.message)
        }
        metadata.addDirectory(directory)
    }

    public func set4ByteString(directory: Directory, tagType: Int32, reader: RandomAccessReader): Unit {
        let i = reader.getInt32(tagType)
        if (i != 0) {
            directory.setString(tagType, getStringFromInt32(i))
        }
    }

    public func setInt32(directory: Directory, tagType: Int32, reader: RandomAccessReader): Unit {
        let l = reader.getInt32(tagType)
        if (l != 0) {
            directory.setInt(tagType, l)
        }
    }

    private func setInt64(directory: Directory, tagType: Int32, reader: RandomAccessReader): Unit {
        let l = reader.getInt64(tagType)
        if (l != 0) {
            directory.setLong(tagType, l)
        }
    }

    private func setDate(directory: IccDirectory, tagType: Int32, reader: RandomAccessReader): Unit {
        let y = reader.getUInt16(tagType)
        let m = reader.getUInt16(tagType + 2)
        let d = reader.getUInt16(tagType + 4)
        let h = reader.getUInt16(tagType + 6)
        let M = reader.getUInt16(tagType + 8)
        let s = reader.getUInt16(tagType + 10)
        if (DateUtil.isValidDate(y, m - 1, d) && DateUtil.isValidTime(h, M, s)) {

            let dateString = "${y}:${OtherUtil.timeTo24Hour(Int64(m))}:${OtherUtil.timeTo24Hour(Int64(d))} ${OtherUtil.timeTo24Hour(Int64(h))}:${OtherUtil.timeTo24Hour(Int64(M))}:${OtherUtil.timeTo24Hour(Int64(s))}"
            directory.setString(tagType, dateString)
        } else {
            directory.addError("ICC data describes an invalid date/time: year=${y} month=${m} day=${d} hour=${h} minute=${m} second=${s}")
        }
    }

    public static func getStringFromInt32(d: Int32): String {
        let b = [UInt8((Int64(d) & 0xFF000000) >> 24), UInt8((d & 0x00FF0000) >> 16), UInt8((d & 0x0000FF00) >> 8), UInt8(d & 0x000000FF)]
        return OtherUtil.bytes2StringByChartSet(b, Charsets.forName("UTF-8").getOrThrow())
    }
}
