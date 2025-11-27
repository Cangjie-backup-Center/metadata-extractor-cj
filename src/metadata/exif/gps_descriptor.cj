/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class GpsDescriptor <: TagDescriptor<GpsDirectory> {

    public init(directory: GpsDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0000 => return getGpsVersionIdDescription()
            case 0x0006 => return getGpsAltitudeDescription()
            case 0x0005 => return getGpsAltitudeRefDescription()
            case 0x0009 => return getGpsStatusDescription()
            case 0x000A => return getGpsMeasureModeDescription()
            case 0x000B => return getGpsDopDescription()
            case 0x000C => return getGpsSpeedRefDescription()
            case 0x000D => return getGpsSpeedDescription()
            case 0x000E | 0x0010 | 0x0017 => return getGpsDirectionReferenceDescription(tagType)
            case 0x000F | 0x0011 | 0x0018 => return getGpsDirectionDescription(tagType)
            case 0x0014 => return getGpsDestLatitudeDescription()
            case 0x0016 => return getGpsDestLongitudeDescription()
            case 0x0019 => return getGpsDestinationReferenceDescription()
            case 0x001A => return getGpsDestDistanceDescription()
            case 0x0007 => return getGpsTimeStampDescription()
            case 0x0004 => return getGpsLongitudeDescription()
            case 0x0002 => return getGpsLatitudeDescription()
            case 0x001B => return getGpsProcessingMethodDescription()
            case 0x001C => return getGpsAreaInformationDescription()
            case 0x001E => return getGpsDifferentialDescription()
            case 0x001F => return getGpsHPositioningErrorDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getGpsVersionIdDescription(): ?String {
        return getVersionBytesDescription(GpsDirectory.TAG_VERSION_ID, 1)
    }

    public func getGpsLatitudeDescription(): ?String {
        let location = (_directory as GpsDirectory).getOrThrow().getGeoLocation() ?? return None
        return GeoLocation.decimalToDegreesMinutesSecondsString(location.getLatitude()) 
        
    }

    public func getGpsLongitudeDescription(): ?String {
        let location = (_directory as GpsDirectory).getOrThrow().getGeoLocation() ?? return None
        return GeoLocation.decimalToDegreesMinutesSecondsString(location.getLongitude()) 
    }

    public func getGpsTimeStampDescription(): ?String {
        let timeComponents = _directory.getRationalArray(GpsDirectory.TAG_TIME_STAMP) ?? return None
        var millonsSecond = OtherUtil.decimalFormatMath(timeComponents[2].doubleValue(),"0.###")
        return "${OtherUtil.timeTo24Hour(Int64(timeComponents[0].intValue()))}:${OtherUtil.timeTo24Hour(Int64(timeComponents[1].intValue()))}:${OtherUtil.timeTo24Hour(Int64(timeComponents[2].intValue()))}${millonsSecond[(millonsSecond.size-4)..]} UTC"
    }
    public func getGpsDestLatitudeDescription(): ?String {
        return getGeoLocationDimension(GpsDirectory.TAG_DEST_LATITUDE, GpsDirectory.TAG_DEST_LATITUDE_REF, "S")
    }

    public func getGpsDestLongitudeDescription(): ?String {
        return getGeoLocationDimension(GpsDirectory.TAG_DEST_LONGITUDE, GpsDirectory.TAG_DEST_LONGITUDE_REF, "W")
    }

    private func getGeoLocationDimension(tagValue: Int32, tagRef: Int32, positiveRef: String): ?String {
        let values1 = _directory.getRationalArray(tagValue) ?? return None
        let ref = _directory.getString(tagRef) ?? return None
        if (values1.size != 3) {
            return None
        }
        let dec = GeoLocation.degreesMinutesSecondsToDecimal(values1[0], values1[1], values1[2], ref.equalsIgnoreAsciiCase(positiveRef)) ?? return None
        return GeoLocation.decimalToDegreesMinutesSecondsString(dec) 
    }

    public func getGpsDestinationReferenceDescription(): ?String {
        let value = _directory.getString(GpsDirectory.TAG_DEST_DISTANCE_REF) ?? return None
        let distanceRef = value.trimAscii()
        if ("K".equalsIgnoreAsciiCase(distanceRef)) {
            return "kilometers"
        } else {
            if ("M".equalsIgnoreAsciiCase(distanceRef)) {
                return "miles"
            } else {
                if ("N".equalsIgnoreAsciiCase(distanceRef)) {
                    return "knots"
                } else {
                    return "Unknown (" + distanceRef + ")"
                }
            }
        }
    }

    public func getGpsDestDistanceDescription(): ?String {
        if(let Some(value) <- _directory.getRational(GpsDirectory.TAG_DEST_DISTANCE)){
            if(let Some(unit) <- getGpsDestinationReferenceDescription()){
                return "${OtherUtil.decimalFormat(value.doubleValue(),"0.##")} ${unit.toAsciiLower()}"
            }else{
                return "${OtherUtil.decimalFormat(value.doubleValue(),"0.##")} unit"
            }
        }
        return None
    }

    public func getGpsDirectionDescription(tagType: Int32): ?String {
        let angle = _directory.getRational(tagType)
        let value: String = if (angle.isSome()) { 
            OtherUtil.decimalFormat(angle.getOrThrow().doubleValue(),"0.##")
        } else { 
            _directory.getString(tagType)
        } ?? return None
        if (value.trimAscii().size == 0) { 
            return None 
        } else { 
            return value.trimAscii() + " degrees" 
        }
    }

    public func getGpsDirectionReferenceDescription(tagType: Int32): ?String {
        let value = _directory.getString(tagType) ?? return None
        let gpsDistRef = value.trimAscii()
        if ("T".equalsIgnoreAsciiCase(gpsDistRef)) {
            return "True direction"
        } else {
            if ("M".equalsIgnoreAsciiCase(gpsDistRef)) {
                return "Magnetic direction"
            } else {
                return "Unknown (" + gpsDistRef + ")"
            }
        }
    }

    public func getGpsDopDescription(): ?String {
        let value = _directory.getRational(GpsDirectory.TAG_DOP) ?? return None
        return OtherUtil.decimalFormat(value.doubleValue(),"0.##")
    }

    public func getGpsSpeedRefDescription(): ?String {
        let value = _directory.getString(GpsDirectory.TAG_SPEED_REF) ?? return None
        let gpsSpeedRef = value.trimAscii()
        if ("K".equalsIgnoreAsciiCase(gpsSpeedRef)) {
            return "km/h"
        } else {
            if ("M".equalsIgnoreAsciiCase(gpsSpeedRef)) {
                return "mph"
            } else {
                if ("N".equalsIgnoreAsciiCase(gpsSpeedRef)) {
                    return "knots"
                } else {
                    return "Unknown (" + gpsSpeedRef + ")"
                }
            }
        }
    }

    public func getGpsSpeedDescription(): ?String {
        let value = _directory.getRational(GpsDirectory.TAG_SPEED) ?? return None
        let unit = getGpsSpeedRefDescription() 
        let units = if (unit.isNone()) {
            "unit"     
        } else {
            unit.getOrThrow().toAsciiLower()
        }
        return OtherUtil.decimalFormatMath(value.doubleValue(),"0.##") + " " + units
    }

    public func getGpsMeasureModeDescription(): ?String {
        let value = _directory.getString(GpsDirectory.TAG_MEASURE_MODE) ?? return None
        let gpsSpeedMeasureMode = value.trimAscii()
        if ("2".equalsIgnoreAsciiCase(gpsSpeedMeasureMode)) {
            return "2-dimensional measurement"
        } else {
            if ("3".equalsIgnoreAsciiCase(gpsSpeedMeasureMode)) {
                return "3-dimensional measurement"
            } else {
                return "Unknown (" + gpsSpeedMeasureMode + ")"
            }
        }
    }

    public func getGpsStatusDescription(): ?String {
        let value = _directory.getString(GpsDirectory.TAG_STATUS) ?? return None
        let gpsStatus = value.trimAscii()
        if ("A".equalsIgnoreAsciiCase(gpsStatus)) {
            return "Active (Measurement in progress)"
        } else {
            if ("V".equalsIgnoreAsciiCase(gpsStatus)) {
                return "Void (Measurement Interoperability)"
            } else {
                return "Unknown (" + gpsStatus + ")"
            }
        }
    }

    public func getGpsAltitudeRefDescription(): ?String {
        return getIndexedDescription(GpsDirectory.TAG_ALTITUDE_REF, ["Sea level", "Below sea level"])
    }

    public func getGpsAltitudeDescription(): ?String {
        let value = _directory.getRational(GpsDirectory.TAG_ALTITUDE) ?? return None
        return OtherUtil.decimalFormat(value.doubleValue(),"0.##") + " metres" 
    }

    public func getGpsProcessingMethodDescription(): ?String {
        return getEncodedTextDescription(GpsDirectory.TAG_PROCESSING_METHOD)
    }

    public func getGpsAreaInformationDescription(): ?String {
        return getEncodedTextDescription(GpsDirectory.TAG_AREA_INFORMATION)
    }

    public func getGpsDifferentialDescription(): ?String {
        return getIndexedDescription(GpsDirectory.TAG_DIFFERENTIAL, ["No Correction", "Differential Corrected"])
    }

    public func getGpsHPositioningErrorDescription(): ?String {
        let value = _directory.getRational(GpsDirectory.TAG_H_POSITIONING_ERROR) ?? return None
        return OtherUtil.decimalFormat(value.doubleValue(),"0.##") + " metres" 
    }

    public func getDegreesMinutesSecondsDescription(): ?String {
        let location = (_directory as GpsDirectory).getOrThrow().getGeoLocation() ?? return None
        return location.toDMSString() 
    }
}
