/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

import std.time.*

public class GpsDirectory <: ExifDirectoryBase {

    private static let _class_Name = "GpsDirectory"

    public static let TAG_VERSION_ID: Int32 = 0x0000

    public static let TAG_LATITUDE_REF: Int32 = 0x0001

    public static let TAG_LATITUDE: Int32 = 0x0002

    public static let TAG_LONGITUDE_REF: Int32 = 0x0003

    public static let TAG_LONGITUDE: Int32 = 0x0004

    public static let TAG_ALTITUDE_REF: Int32 = 0x0005

    public static let TAG_ALTITUDE: Int32 = 0x0006

    public static let TAG_TIME_STAMP: Int32 = 0x0007

    public static let TAG_SATELLITES: Int32 = 0x0008

    public static let TAG_STATUS: Int32 = 0x0009

    public static let TAG_MEASURE_MODE: Int32 = 0x000A

    public static let TAG_DOP: Int32 = 0x000B

    public static let TAG_SPEED_REF: Int32 = 0x000C

    public static let TAG_SPEED: Int32 = 0x000D

    public static let TAG_TRACK_REF: Int32 = 0x000E

    public static let TAG_TRACK: Int32 = 0x000F

    public static let TAG_IMG_DIRECTION_REF: Int32 = 0x0010

    public static let TAG_IMG_DIRECTION: Int32 = 0x0011

    public static let TAG_MAP_DATUM: Int32 = 0x0012

    public static let TAG_DEST_LATITUDE_REF: Int32 = 0x0013

    public static let TAG_DEST_LATITUDE: Int32 = 0x0014

    public static let TAG_DEST_LONGITUDE_REF: Int32 = 0x0015

    public static let TAG_DEST_LONGITUDE: Int32 = 0x0016

    public static let TAG_DEST_BEARING_REF: Int32 = 0x0017

    public static let TAG_DEST_BEARING: Int32 = 0x0018

    public static let TAG_DEST_DISTANCE_REF: Int32 = 0x0019

    public static let TAG_DEST_DISTANCE: Int32 = 0x001A

    public static let TAG_PROCESSING_METHOD: Int32 = 0x001B

    public static let TAG_AREA_INFORMATION: Int32 = 0x001C

    public static let TAG_DATE_STAMP: Int32 = 0x001D

    public static let TAG_DIFFERENTIAL: Int32 = 0x001E

    public static let TAG_H_POSITIONING_ERROR: Int32 = 0x001F

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        addExifTagNames(_tagNameMap)
        _tagNameMap.add(TAG_VERSION_ID, "GPS Version ID")
        _tagNameMap.add(TAG_LATITUDE_REF, "GPS Latitude Ref")
        _tagNameMap.add(TAG_LATITUDE, "GPS Latitude")
        _tagNameMap.add(TAG_LONGITUDE_REF, "GPS Longitude Ref")
        _tagNameMap.add(TAG_LONGITUDE, "GPS Longitude")
        _tagNameMap.add(TAG_ALTITUDE_REF, "GPS Altitude Ref")
        _tagNameMap.add(TAG_ALTITUDE, "GPS Altitude")
        _tagNameMap.add(TAG_TIME_STAMP, "GPS Time-Stamp")
        _tagNameMap.add(TAG_SATELLITES, "GPS Satellites")
        _tagNameMap.add(TAG_STATUS, "GPS Status")
        _tagNameMap.add(TAG_MEASURE_MODE, "GPS Measure Mode")
        _tagNameMap.add(TAG_DOP, "GPS DOP")
        _tagNameMap.add(TAG_SPEED_REF, "GPS Speed Ref")
        _tagNameMap.add(TAG_SPEED, "GPS Speed")
        _tagNameMap.add(TAG_TRACK_REF, "GPS Track Ref")
        _tagNameMap.add(TAG_TRACK, "GPS Track")
        _tagNameMap.add(TAG_IMG_DIRECTION_REF, "GPS Img Direction Ref")
        _tagNameMap.add(TAG_IMG_DIRECTION, "GPS Img Direction")
        _tagNameMap.add(TAG_MAP_DATUM, "GPS Map Datum")
        _tagNameMap.add(TAG_DEST_LATITUDE_REF, "GPS Dest Latitude Ref")
        _tagNameMap.add(TAG_DEST_LATITUDE, "GPS Dest Latitude")
        _tagNameMap.add(TAG_DEST_LONGITUDE_REF, "GPS Dest Longitude Ref")
        _tagNameMap.add(TAG_DEST_LONGITUDE, "GPS Dest Longitude")
        _tagNameMap.add(TAG_DEST_BEARING_REF, "GPS Dest Bearing Ref")
        _tagNameMap.add(TAG_DEST_BEARING, "GPS Dest Bearing")
        _tagNameMap.add(TAG_DEST_DISTANCE_REF, "GPS Dest Distance Ref")
        _tagNameMap.add(TAG_DEST_DISTANCE, "GPS Dest Distance")
        _tagNameMap.add(TAG_PROCESSING_METHOD, "GPS Processing Method")
        _tagNameMap.add(TAG_AREA_INFORMATION, "GPS Area Information")
        _tagNameMap.add(TAG_DATE_STAMP, "GPS Date Stamp")
        _tagNameMap.add(TAG_DIFFERENTIAL, "GPS Differential")
        _tagNameMap.add(TAG_H_POSITIONING_ERROR, "GPS Horizontal Positioning Error")
    }

    public init() {
        super()
        this.setDescriptor(GpsDescriptor(this))
    }

    public override func getName(): String {
        return "GPS"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }

    public func getGeoLocation(): ?GeoLocation {
        let latitudes = getRationalArray(TAG_LATITUDE) ?? return None
        let longitudes = getRationalArray(TAG_LONGITUDE) ?? return None
        let latitudeRef = getString(TAG_LATITUDE_REF) ?? return None
        let longitudeRef = getString(TAG_LONGITUDE_REF) ?? return None
        if (latitudes.size != 3) {
            return None
        }
        if (longitudes.size != 3) {
            return None
        }
        let lat = GeoLocation.degreesMinutesSecondsToDecimal(latitudes[0], latitudes[1], latitudes[2], latitudeRef.equalsIgnoreAsciiCase("S")) ?? return None
        let lon = GeoLocation.degreesMinutesSecondsToDecimal(longitudes[0], longitudes[1], longitudes[2], longitudeRef.equalsIgnoreAsciiCase("W")) ?? return None
        return GeoLocation(lat, lon)
    }

    public func getGpsDate(): ?DateTime {
        let date = getString(TAG_DATE_STAMP) ?? return None
        let timeComponents = getRationalArray(TAG_TIME_STAMP) ?? return None
        if (timeComponents.size != 3) {
            return None
        }
        let dateTime = "${date} ${OtherUtil.timeTo24Hour(Int64(timeComponents[0].intValue()))}:${OtherUtil.timeTo24Hour(Int64(timeComponents[1].intValue()))}:${OtherUtil.formatFloat64Accuracy(OtherUtil.decimalFormat(timeComponents[2].doubleValue(),"0.###"),3)} UTC"
        try {
            let pattern = "yyyy:MM:dd HH:mm:ss.S z"
            return DateTime.parse(dateTime, pattern)
        } catch (e: TimeParseException ) {
            return None
        }
    }
}
