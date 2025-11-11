/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import std.time.*
import std.convert.*


/**
 * Represents an age in years, months, days, hours, minutes and seconds.
 * <p>
 * Used by certain Panasonic cameras which have face recognition features.
 *
 * 
 */
public class Age {
    private let _years: Int32

    private let _months: Int32

    private let _days: Int32

    private let _hours: Int32

    private let _minutes: Int32

    private let _seconds: Int32

    /**
     * Parses an age object from the string format used by Panasonic cameras:
     * <code>0031:07:15 00:00:00</code>
     *
     * @param s The String in format <code>0031:07:15 00:00:00</code>.
     * @return The parsed Age object, or null if the value could not be parsed
     */
    public static func fromPanasonicString(s: String): ?Age {
        if (s.size != 19 || s.startsWith("9999:99:99")) {
            return None
        }
        try {
            let years = Int32.parse(s[0..4])
            let months =  Int32.parse(s[5..7])
            let days = Int32.parse(s[8..10])
            let hours = Int32.parse(s[11..13])
            let minutes = Int32.parse(s[14..16])
            let seconds = Int32.parse(s[17..19])
            println("${years} ${months} ${days} ${hours} ${minutes} ${seconds}")
            return Age(years, months, days, hours, minutes, seconds)
        } catch (ignored: Exception) {
            return None
        }
    }

    public init(years: Int32, months: Int32, days: Int32, hours: Int32, minutes: Int32, seconds: Int32) {
        _years = years
        _months = months
        _days = days
        _hours = hours
        _minutes = minutes
        _seconds = seconds
    }

    public func getYears(): Int32 {
        return _years
    }

    public func getMonths(): Int32 {
        return _months
    }

    public func getDays(): Int32 {
        return _days
    }

    public func getHours(): Int32 {
        return _hours
    }

    public func getMinutes(): Int32 {
        return _minutes
    }

    public func getSeconds(): Int32 {
        return _seconds
    }

    public func toString(): String {
        return "${_years}:${_months}:${_days} ${_hours}:${_minutes}:${_seconds}"
    }

    public func toFriendlyString(): String {
        let result = StringBuilder()
        appendAgePart(result, _years, "year")
        appendAgePart(result, _months, "month")
        appendAgePart(result, _days, "day")
        appendAgePart(result, _hours, "hour")
        appendAgePart(result, _minutes, "minute")
        appendAgePart(result, _seconds, "second")
        return result.toString()
    }

    private static func appendAgePart(result: StringBuilder, num: Int32, singularName: String): Unit {
        if (num == 0) {
            return
        }
        if (Int64(result.size) != 0) {
            result.append(r' ')
        }
        result.append(num)
        result.append(r' ')
        result.append(singularName)
        if (num != 1) {
            result.append(r's')
        }
    }

    public func getClassTypeName():String{
        return "Age"
    }

    public func equals(o: Object): Bool {
        if (refEq(this, o)) {
            return true
        }

        let age = (o as Age).getOrThrow()
        if (this.getClassTypeName() != age.getClassTypeName()) {
            return false
        }
        if (_days != age._days) {
            return false
        }
        if (_hours != age._hours) {
            return false
        }
        if (_minutes != age._minutes) {
            return false
        }
        if (_months != age._months) {
            return false
        }
        if (_seconds != age._seconds) {
            return false
        }
        if (_years != age._years) {
            return false
        }
        return true
    }

    @OverflowWrapping
    public func hashCode(): Int64 {
        var result  = _years
        result = 31 * result + _months
        result = 31 * result + _days
        result = 31 * result + _hours
        result = 31 * result + _minutes
        result = 31 * result + _seconds
        return Int64(result)
    }
}
