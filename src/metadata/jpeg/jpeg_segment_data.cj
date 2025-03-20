/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*
import metadata_extractor4cj.lang.*
import std.collection.*
import std.convert.*


public class JpegSegmentData {

    public let _segmentDataMap = HashMap<UInt8, ArrayList<Array<UInt8>>>(10)

    public func addSegment(segmentType: UInt8, segmentInt8s: Array<UInt8>): Unit {
        getOrCreateSegmentList(segmentType).add(segmentInt8s)
    }

    /**
     * Gets the set of JPEG segment type identifiers.
     */
    public func getSegmentTypes(): Iterable<JpegSegmentType> {
        let segmentTypes: ArrayList<JpegSegmentType> = ArrayList<JpegSegmentType>()
        for (segmentTypeInt8 in _segmentDataMap.keys()) {
            let segmentType = JpegSegmentType.fromByte(segmentTypeInt8)
            if (Some(segmentType).isNone()) {
                throw Exception("Should not have a segmentTypeInt8 that is not in the enum: ")
            }
            segmentTypes.add(segmentType)
        }
        return segmentTypes
    }

    public func getSegment(segmentType: UInt8): Array<UInt8> {
        return getSegment(segmentType, 0)
    }

    public func getSegment(segmentType: JpegSegmentType): Array<UInt8> {
        return getSegment(segmentType.byteValue, 0)
    }

    public func getSegment(segmentType: JpegSegmentType,occurrence: Int32): Array<UInt8> {
        return getSegment(segmentType.byteValue, occurrence)
    }

    public func getSegment(segmentType: UInt8,occurrence: Int32): Array<UInt8> {
        let segmentList = getSegmentList(segmentType)
        return if (Some(segmentList).isSome() && Int32(segmentList.size) > occurrence) { segmentList[Int64(occurrence)] } else { [] }
    }

    public func getSegments(segmentType: JpegSegmentType): Iterable<Array<UInt8>> {
        return getSegments(segmentType.byteValue)
    }

    public func getSegments(segmentType: UInt8): Iterable<Array<UInt8>> {
        let segmentList = getSegmentList(segmentType)
        return if (Some(segmentList).isNone()) { ArrayList<Array<UInt8>>() } else { segmentList }
    }

    public func getSegmentCount(segmentType: JpegSegmentType): Int32 {
        return getSegmentCount(segmentType.byteValue)
    }

    public func getSegmentCount(segmentType: UInt8): Int32 {
        let segmentList = getSegmentList(segmentType)
        return if (Some(segmentList).isNone()) { 0 } else { Int32(segmentList.size) }
    }

    public func removeSegmentOccurrence(segmentType: JpegSegmentType,occurrence: Int32): Unit {
        removeSegmentOccurrence(segmentType.byteValue, occurrence)
    }

    public func removeSegmentOccurrence(segmentType: UInt8,occurrence: Int32): Unit {
        var segmentList = _segmentDataMap.get(segmentType)
        segmentList.getOrThrow().remove(at:Int64(occurrence))
    }

    /**
     * Removes all segments from the collection having the specified type.
     *
     * @param segmentType identifies the required segment
     */
    public func removeSegment(segmentType: JpegSegmentType): Unit {
        removeSegment(segmentType.byteValue)
    }

    /**
     * Removes all segments from the collection having the specified type.
     *
     * @param segmentType identifies the required segment
     */
    public func removeSegment(segmentType: UInt8): Unit {
        _segmentDataMap.remove(segmentType)
    }

    /**
     * Determines whether data is present for a given segment type.
     *
     * @param segmentType identifies the required segment
     * @return true if data exists, otherwise false
     */
    public func containsSegment(segmentType: JpegSegmentType): Bool {
        return containsSegment(segmentType.byteValue)
    }

    /**
     * Determines whether data is present for a given segment type.
     *
     * @param segmentType identifies the required segment
     * @return true if data exists, otherwise false
     */
    public func containsSegment(segmentType: UInt8): Bool {
        return _segmentDataMap.contains(segmentType)
    }

    private func getSegmentList(segmentType: UInt8): ArrayList<Array<UInt8>> {

        var segmentList: ArrayList<Array<UInt8>> = ArrayList<Array<UInt8>>()
        var segmentData = _segmentDataMap.get(segmentType)
        if(segmentData.isSome()){
            return segmentData.getOrThrow()
        }
        return  segmentList
    }

    private func getOrCreateSegmentList(segmentType: UInt8): ArrayList<Array<UInt8>> {
        var segmentList: ArrayList<Array<UInt8>>
        if (_segmentDataMap.contains(segmentType)) {
            segmentList = _segmentDataMap.get(segmentType).getOrThrow()
        } else {
            segmentList = ArrayList<Array<UInt8>>()
            _segmentDataMap.add(segmentType, segmentList)
        }
        return segmentList
    }
}
