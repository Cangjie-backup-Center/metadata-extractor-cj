/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.iptc
import metadata_extractor4cj.metadata.*


public class IptcDescriptor <: TagDescriptor<IptcDirectory> {
    public init(directory: IptcDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0237 => return getDateCreatedDescription()
            case 0x023E => return getDigitalDateCreatedDescription()
            case 0x0146 => return getDateSentDescription()
            case 0x0225 => return getExpirationDateDescription()
            case 0x0226 => return getExpirationTimeDescription()
            case 0x0114 => return getFileFormatDescription()
            case 0x0219 => return getKeywordsDescription()
            case 0x022F => return getReferenceDateDescription()
            case 0X021E => return getReleaseDateDescription()
            case 0x0223 => return getReleaseTimeDescription()
            case 0X023C => return getTimeCreatedDescription()
            case 0x023F => return getDigitalTimeCreatedDescription()
            case 0x0150 => return getTimeSentDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getDateDescription(tagType: Int32): ?String {
        if(let Some(s) <- _directory.getString(tagType)){
            if (Int64(s.size) == 8) {
                return s[0..4] + r':'.toString() + s[4..6] + r':'.toString() + s[6..]
            }
            return s
        }
        return None
    }

    public func getTimeDescription(tagType: Int32): ?String {
        if(let Some(s) <- _directory.getString(tagType)){
            if (Int64(s.size) == 6 || Int64(s.size) == 11) {
                return s[0..2] + r':'.toString() + s[2..4] + r':'.toString() + s[4..]
            }
            return s
        }
        return None
    }

    public func getFileFormatDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(IptcDirectory.TAG_FILE_FORMAT)){
            match (value) {
                case 0 => return "No ObjectData"
                case 1 => return "IPTC-NAA Digital Newsphoto Parameter Record"
                case 2 => return "IPTC7901 Recommended Message Format"
                case 3 => return "Tagged Image File Format (Adobe/Aldus Image data)"
                case 4 => return "Illustrator (Adobe Graphics data)"
                case 5 => return "AppleSingle (Apple Computer Inc)"
                case 6 => return "NAA 89-3 (ANPA 1312)"
                case 7 => return "MacBinary II"
                case 8 => return "IPTC Unstructured Character Oriented File Format (UCOFF)"
                case 9 => return "United Press International ANPA 1312 variant"
                case 10 => return "United Press International Down-Load Message"
                case 11 => return "JPEG File Interchange (JFIF)"
                case 12 => return "Photo-CD Image-Pac (Eastman Kodak)"
                case 13 => return "Bit Mapped Graphics File [.BMP] (Microsoft)"
                case 14 => return "Digital Audio File [.WAV] (Microsoft & Creative Labs)"
                case 15 => return "Audio plus Moving Video [.AVI] (Microsoft)"
                case 16 => return "PC DOS/Windows Executable Files [.COM][.EXE]"
                case 17 => return "Compressed Binary File [.ZIP] (PKWare Inc)"
                case 18 => return "Audio Interchange File Format AIFF (Apple Computer Inc)"
                case 19 => return "RIFF Wave (Microsoft Corporation)"
                case 20 => return "Freehand (Macromedia/Aldus)"
                case 21 => return "Hypertext Markup Language [.HTML] (The Internet Society)"
                case 22 => return "MPEG 2 Audio Layer 2 (Musicom), ISO/IEC"
                case 23 => return "MPEG 2 Audio Layer 3, ISO/IEC"
                case 24 => return "Portable Document File [.PDF] Adobe"
                case 25 => return "News Industry Text Format (NITF)"
                case 26 => return "Tape Archive [.TAR]"
                case 27 => return "Tidningarnas Telegrambyra NITF version (TTNITF DTD)"
                case 28 => return "Ritzaus Bureau NITF version (RBNITF DTD)"
                case 29 => return "Corel Draw [.CDR]"
                case _ => return "Unknown (${value})"
            }
            return value.toString()
            }
        return None

    }

    public func getByLineDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_BY_LINE)
    }

    public func getByLineTitleDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_BY_LINE_TITLE)
    }

    public func getCaptionDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_CAPTION)
    }

    public func getCategoryDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_CATEGORY)
    }

    public func getCityDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_CITY)
    }

    public func getCopyrightNoticeDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_COPYRIGHT_NOTICE)
    }

    public func getCountryOrPrimaryLocationDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_COUNTRY_OR_PRIMARY_LOCATION_NAME)
    }

    public func getCreditDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_CREDIT)
    }

    public func getDateCreatedDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_DATE_CREATED)
    }

    public func getDigitalDateCreatedDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_DIGITAL_DATE_CREATED)
    }

    public func getDateSentDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_DATE_SENT)
    }

    public func getExpirationDateDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_EXPIRATION_DATE)
    }

    public func getExpirationTimeDescription(): ?String {
        return getTimeDescription(IptcDirectory.TAG_EXPIRATION_TIME)
    }

    public func getHeadlineDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_HEADLINE)
    }

    public func getKeywordsDescription(): ?String {
        if(let Some(keywords) <- _directory.getStringArray(IptcDirectory.TAG_KEYWORDS)){
            var keywordsStr = keywords.toString().trimEnd("]").trimStart("[")
            keywordsStr.replace(",", ";")
            return keywordsStr
        }
        return None
    }

    public func getObjectNameDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_OBJECT_NAME)
    }

    public func getOriginalTransmissionReferenceDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_ORIGINAL_TRANSMISSION_REFERENCE)
    }

    public func getOriginatingProgramDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_ORIGINATING_PROGRAM)
    }

    public func getProvinceOrStateDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_PROVINCE_OR_STATE)
    }

    public func getRecordVersionDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_APPLICATION_RECORD_VERSION)
    }

    public func getReferenceDateDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_REFERENCE_DATE)
    }

    public func getReleaseDateDescription(): ?String {
        return getDateDescription(IptcDirectory.TAG_RELEASE_DATE)
    }

    public func getReleaseTimeDescription(): ?String {
        return getTimeDescription(IptcDirectory.TAG_RELEASE_TIME)
    }

    public func getSourceDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_SOURCE)
    }

    public func getSpecialInstructionsDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_SPECIAL_INSTRUCTIONS)
    }

    public func getSupplementalCategoriesDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_SUPPLEMENTAL_CATEGORIES)
    }

    public func getTimeCreatedDescription(): ?String {
        return getTimeDescription(IptcDirectory.TAG_TIME_CREATED)
    }

    public func getDigitalTimeCreatedDescription(): ?String {
        return getTimeDescription(IptcDirectory.TAG_DIGITAL_TIME_CREATED)
    }

    public func getTimeSentDescription(): ?String {
        return getTimeDescription(IptcDirectory.TAG_TIME_SENT)
    }

    public func getUrgencyDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_URGENCY)
    }

    public func getWriterDescription(): ?String {
        return _directory.getString(IptcDirectory.TAG_CAPTION_WRITER)
    }
}
