/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import metadata_extractor4cj.tools.*

public class GeoLocation <: Equatable<GeoLocation> & ToString{
    private let _latitude: Float64

    private let _longitude: Float64

    public init(latitude: Float64, longitude: Float64) {
        _latitude = latitude
        _longitude = longitude
    }

    public func getLatitude(): Float64 {
        return _latitude
    }

    public func getLongitude(): Float64 {
        return _longitude
    }

    public func isZero(): Bool {
        return _latitude == 0.0 && _longitude == 0.0
    }

    public static func decimalToDegreesMinutesSecondsString(decimal: Float64): String {
        let dms = decimalToDegreesMinutesSeconds(decimal)
        return "${OtherUtil.decimalFormat(dms[0],"0.##")}° ${OtherUtil.decimalFormat(dms[1],"0.##")}\' ${OtherUtil.decimalFormatMath(dms[2],"0.##")}\""  
    }

    public static func decimalToDegreesMinutesSeconds(decimal: Float64): Array<Float64> {
        let d = Int64(decimal)
        let m = abs((decimal- Float64(d))*60.0)
        let s = (m-Float64(Int64(m)))*60.0
        return [Float64(d), Float64(Int64(m)), s]
    }

    public static func degreesMinutesSecondsToDecimal(degs: Rational,mins: Rational,secs: Rational,isNegative: Bool): Option<Float64> {
        var decimal = abs(degs.doubleValue()) + mins.doubleValue() / 60.0 + secs.doubleValue() / 3600.0
        if (decimal.isNaN()) {
            return Option<Float64>.None
        }
        if (isNegative) {
            decimal *= -1.0
        }
        return decimal
    }

    public func getClassName(){
        return "GeoLocation"
    }


    public operator func ==(that: GeoLocation): Bool {
        if (refEq(this, that)) {
            return true
        }
        if (this.getClassName() == that.getClassName()) {
            return false
        }
        if (that._latitude != this._latitude) {
            return false
        }
        if (that._longitude != this._longitude) {
            return false
        }
        return true
    }

    public operator func !=(that : GeoLocation): Bool {
        return !(this == that)
    }

    public override func toString(): String {
        return _latitude.toString() + ", " + _longitude.toString()
    }

    public func toDMSString(): String {
        return (decimalToDegreesMinutesSecondsString(_latitude)) + ", " + (decimalToDegreesMinutesSecondsString(_longitude))
    }
}
