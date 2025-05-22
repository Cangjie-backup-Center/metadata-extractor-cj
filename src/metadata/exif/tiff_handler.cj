/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public interface TiffHandler {
    func setTiffMarker(marker: Int32): Unit

    func tryEnterSubIfd(tagId: Int32): Bool

    func hasFollowerIfd(): Bool

    func endingIFD(): Unit

    func tryCustomProcessFormat(tagId: Int32, formatCode: Int32, componentCount: Int64): ?Int64

    func customProcessTag(tagOffset: Int32, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: Int32, reader: RandomAccessReader, tagId: Int32, byteCount: Int32): ?Bool

    func warn(message: String): Unit

    func error(message: String): Unit

    func setByteArray(tagId: Int32, bytes: Array<UInt8>): Unit

    func setString(tagId: Int32, string: StringValue): Unit

    func setRational(tagId: Int32, rational: Rational): Unit

    func setRationalArray(tagId: Int32, array: Array<Rational>): Unit

    func setFloat(tagId: Int32, float32: Float32): Unit

    func setFloatArray(tagId: Int32, array: Array<Float32>): Unit

    func setDouble(tagId: Int32, double64: Float64): Unit

    func setDoubleArray(tagId: Int32, array: Array<Float64>): Unit

    func setInt8s(tagId: Int32, int8s: UInt8): Unit

    func setInt8sArray(tagId: Int32, array: Array<UInt8>): Unit

    func setInt8u(tagId: Int32, int8u: Int16): Unit

    func setInt8uArray(tagId: Int32, array: Array<Int16>): Unit

    func setInt16s(tagId: Int32, int16s: Int32): Unit

    func setInt16sArray(tagId: Int32, array: Array<Int16>): Unit

    func setInt16u(tagId: Int32, int16u: Int32): Unit

    func setInt16uArray(tagId: Int32, array: Array<Int32>): Unit

    func setInt32s(tagId: Int32, int32s: Int32): Unit

    func setInt32sArray(tagId: Int32, array: Array<Int32>): Unit

    func setInt32u(tagId: Int32, int32u: Int64): Unit

    func setInt32uArray(tagId: Int32, array: Array<Int64>): Unit
}
