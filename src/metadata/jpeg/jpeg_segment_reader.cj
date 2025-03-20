/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.lang.*
import std.collection.*
import std.fs.*
import std.io.*
import encoding.hex.*
import std.convert.*


/**
 * Performs read functions of JPEG files, returning specific file segments.
 * <p>
 * JPEG files are composed of a sequence of consecutive JPEG 'segments'. Each is identified by one of a set of byte
 * values, modelled in the {@link JpegSegmentType} enumeration. Use <code>readSegments</code> to read out the some
 * or all segments into a {@link JpegSegmentData} object, from which the raw JPEG segment byte arrays may be accessed.
 *
 * 
 */
public class JpegSegmentReader {
    private static let SEGMENT_IDENTIFIER:UInt8 = UInt8(0xFF)

    private static let SEGMENT_SOS:UInt8 = UInt8(0xDA)

    private static let MARKER_EOI:UInt8 = UInt8(0xD9)

    public static func readSegments(file: File, segmentTypes: Iterable<JpegSegmentType>): JpegSegmentData {
        try {
            return readSegments(StreamReader(file), segmentTypes)
        } finally {
            if (Some(file).isSome()) {
                file.close()
            }
        }
    }

    public static func readSegments(reader: SequentialReader, segmentTypes: Iterable<JpegSegmentType>): JpegSegmentData {
        if (!reader.isMotorolaByteOrder()) {
            throw Exception("JPEG only supported in Motorola byte order")
        }
        let magicNumber = reader.getUInt16()
        if (magicNumber != 0xFFD8) {
            throw JpegProcessingException("JPEG data is expected to begin with 0xFFD8 (ÿØ) not 0x ${magicNumber}")
        }
        var segmentTypeBytes: Set<UInt8> = HashSet<UInt8>()
        if (Some(segmentTypes).isSome()) {
            segmentTypeBytes = HashSet<UInt8>()
            for (segmentType in segmentTypes) {
                segmentTypeBytes.add(segmentType.byteValue)
            }
        }
        let segmentData = JpegSegmentData()
        do {
            var segmentIdentifier = reader.getInt8()
            var segmentType = reader.getInt8()
            while (segmentIdentifier != SEGMENT_IDENTIFIER || segmentType == SEGMENT_IDENTIFIER || segmentType == 0) {
                segmentIdentifier = segmentType
                segmentType = reader.getInt8()
            }
            if (segmentType == SEGMENT_SOS) {
                return segmentData
            }
            if (segmentType == MARKER_EOI) {
                return segmentData
            }
            var segmentLength = reader.getUInt16()
            segmentLength -= 2
            if (segmentLength < 0) {
                throw JpegProcessingException("JPEG segment size would be less than zero")
                break;
            }
            if (Some(segmentTypeBytes).isNone() || segmentTypeBytes.contains(segmentType)) {
                let segmentBytes = reader.getBytes(segmentLength) 
                if ((segmentLength == Int32(segmentBytes.size))) {
                    segmentData.addSegment(segmentType, segmentBytes)
                }  
            } else {
                if (!reader.trySkip(Int64(segmentLength))) {
                    return segmentData
                }
            }
            
        } while (true)
        return segmentData
    }

    public init() {
        throw Exception("Not intended for instantiation.")
    }

}
