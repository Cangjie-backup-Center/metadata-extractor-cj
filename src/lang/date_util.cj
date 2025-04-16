/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.time.*


public class DateUtil {
    private static var _daysInMonth365: Array<Int32> = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]

    private static let EPOCH_1_JAN_1904:DateTime = DateTime.of(
        year:1904,
        month:January,
        dayOfMonth:1,
        hour:0,
        minute:0,
        second:0,
        nanosecond:0,
        timeZone:TimeZone.UTC)

    public static func isValidDate(year: Int32, month: Int32, day: Int32): Bool {
        if (year < 1 || year > 9999 || month < 0 || month > 11) {
            return false
        }
        var daysInMonth = _daysInMonth365[Int64(month)]
        if (month == 1) {
            let isLeapYear = year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
            if (isLeapYear) {
                daysInMonth++
            }
        }
        return day >= 1 && day <= daysInMonth
    }

    public static func isValidTime(hours: Int32, minutes: Int32, seconds: Int32): Bool {
        return hours >= 0 && hours < 24 && minutes >= 0 && minutes < 60 && seconds >= 0 && seconds < 60
    }

    public static func get1Jan1904EpochDate(seconds: Int64): DateTime {
        return EPOCH_1_JAN_1904.addSeconds(seconds)
    }
}
