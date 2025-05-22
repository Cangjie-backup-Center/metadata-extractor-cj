/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifSubIFDDirectory <: ExifDirectoryBase {

    private static let _class_Name = "ExifSubIFDDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TAG_INTEROP_OFFSET :Int32 = 0xA005

    public init() {
        super()
        this.setDescriptor(ExifSubIFDDescriptor(this))
    }

    public func getName(): String {
        return "Exif SubIFD";
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        addExifTagNames(_tagNameMap)
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getDateModified(): ?DateTime {
        return getDateModified(None)
    }

    public func getDateModified(timeZone: ?TimeZone): ?DateTime {
        if (let Some(parent) <- getParent() && parent.getClassName() == "ExifIFD0Directory") {
            let timeZoneModified = getTimeZone(TAG_TIME_ZONE)
            return parent.getDate(TAG_DATETIME, getString(TAG_SUBSECOND_TIME), if (timeZoneModified.isSome()) { timeZoneModified } else { timeZone })
        } else {
            return None
        }
    }

    public func getDateOriginal(): ?DateTime {
        return getDateOriginal(None)
    }

    public func getDateOriginal(timeZone: ?TimeZone): ?DateTime {
        let timeZoneOriginal = getTimeZone(TAG_TIME_ZONE_ORIGINAL)
        return getDate(TAG_DATETIME_ORIGINAL, getString(TAG_SUBSECOND_TIME_ORIGINAL), if (timeZoneOriginal.isSome()) { timeZoneOriginal } else { timeZone })
    }

    public func getDateDigitized(): ?DateTime {
        return getDateDigitized(None)
    }

    public func getDateDigitized(timeZone: ?TimeZone): ?DateTime {
        let timeZoneDigitized = getTimeZone(TAG_TIME_ZONE_DIGITIZED)
        return getDate(TAG_DATETIME_DIGITIZED, getString(TAG_SUBSECOND_TIME_DIGITIZED), if (timeZoneDigitized.isSome()) { timeZoneDigitized } else { timeZone })
    }

    private func getTimeZone(tagType: Int32): ?TimeZone {
        if (let Some(timeOffset) <- getString(tagType)) {
            let re:Regex = Regex("[\\+\\-]\\d\\d:\\d\\d")
            match(re.find(timeOffset)){
                case Some(r) => return TimeZone.load("GMT" + (timeOffset))
                case None => None
            }
        } else {
            return None
        }
    }
}
