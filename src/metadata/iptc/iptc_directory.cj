/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.iptc
import metadata_extractor4cj.metadata.*
import std.collection.*
import std.time.*

public class IptcDirectory <: Directory {

    private static let _class_Name = "IptcDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_ENVELOPE_RECORD_VERSION : Int32 = 0x0100

    public static let TAG_DESTINATION : Int32 = 0x0105

    public static let TAG_FILE_FORMAT : Int32 = 0x0114

    public static let TAG_FILE_VERSION : Int32 = 0x0116

    public static let TAG_SERVICE_ID : Int32 = 0x011E

    public static let TAG_ENVELOPE_NUMBER : Int32 = 0x0128

    public static let TAG_PRODUCT_ID : Int32 = 0x0132

    public static let TAG_ENVELOPE_PRIORITY : Int32 = 0x013C

    public static let TAG_DATE_SENT : Int32 = 0x0146

    public static let TAG_TIME_SENT : Int32 = 0x0150

    public static let TAG_CODED_CHARACTER_SET : Int32 = 0x015A

    public static let TAG_UNIQUE_OBJECT_NAME : Int32 = 0x0164

    public static let TAG_ARM_IDENTIFIER : Int32 = 0x0178

    public static let TAG_ARM_VERSION : Int32 = 0x017a

    public static let TAG_APPLICATION_RECORD_VERSION : Int32 = 0x0200

    public static let TAG_OBJECT_TYPE_REFERENCE : Int32 = 0x0203

    public static let TAG_OBJECT_ATTRIBUTE_REFERENCE : Int32 = 0x0204

    public static let TAG_OBJECT_NAME : Int32 = 0x0205

    public static let TAG_EDIT_STATUS : Int32 = 0x0207

    public static let TAG_EDITORIAL_UPDATE : Int32 = 0x0208

    public static let TAG_URGENCY : Int32 = 0X020A

    public static let TAG_SUBJECT_REFERENCE : Int32 = 0X020C

    public static let TAG_CATEGORY : Int32 = 0x020F

    public static let TAG_SUPPLEMENTAL_CATEGORIES : Int32 = 0x0214

    public static let TAG_FIXTURE_ID : Int32 = 0x0216

    public static let TAG_KEYWORDS : Int32 = 0x0219

    public static let TAG_CONTENT_LOCATION_CODE : Int32 = 0x021A

    public static let TAG_CONTENT_LOCATION_NAME : Int32 = 0x021B

    public static let TAG_RELEASE_DATE : Int32 = 0X021E

    public static let TAG_RELEASE_TIME : Int32 = 0x0223

    public static let TAG_EXPIRATION_DATE : Int32 = 0x0225

    public static let TAG_EXPIRATION_TIME : Int32 = 0x0226

    public static let TAG_SPECIAL_INSTRUCTIONS : Int32 = 0x0228

    public static let TAG_ACTION_ADVISED : Int32 = 0x022A

    public static let TAG_REFERENCE_SERVICE : Int32 = 0x022D

    public static let TAG_REFERENCE_DATE : Int32 = 0x022F

    public static let TAG_REFERENCE_NUMBER : Int32 = 0x0232

    public static let TAG_DATE_CREATED : Int32 = 0x0237

    public static let TAG_TIME_CREATED : Int32 = 0X023C

    public static let TAG_DIGITAL_DATE_CREATED : Int32 = 0x023E

    public static let TAG_DIGITAL_TIME_CREATED : Int32 = 0x023F

    public static let TAG_ORIGINATING_PROGRAM : Int32 = 0x0241

    public static let TAG_PROGRAM_VERSION : Int32 = 0x0246

    public static let TAG_OBJECT_CYCLE : Int32 = 0x024B

    public static let TAG_BY_LINE : Int32 = 0x0250

    public static let TAG_BY_LINE_TITLE : Int32 = 0x0255

    public static let TAG_CITY : Int32 = 0x025A

    public static let TAG_SUB_LOCATION : Int32 = 0x025C

    public static let TAG_PROVINCE_OR_STATE : Int32 = 0x025F

    public static let TAG_COUNTRY_OR_PRIMARY_LOCATION_CODE : Int32 = 0x0264

    public static let TAG_COUNTRY_OR_PRIMARY_LOCATION_NAME : Int32 = 0x0265

    public static let TAG_ORIGINAL_TRANSMISSION_REFERENCE : Int32 = 0x0267

    public static let TAG_HEADLINE : Int32 = 0x0269

    public static let TAG_CREDIT : Int32 = 0x026E

    public static let TAG_SOURCE : Int32 = 0x0273

    public static let TAG_COPYRIGHT_NOTICE : Int32 = 0x0274

    public static let TAG_CONTACT : Int32 = 0x0276

    public static let TAG_CAPTION : Int32 = 0x0278

    public static let TAG_LOCAL_CAPTION : Int32 = 0x0279

    public static let TAG_CAPTION_WRITER : Int32 = 0x027A

    public static let TAG_RASTERIZED_CAPTION : Int32 = 0x027D

    public static let TAG_IMAGE_TYPE : Int32 = 0x0282

    public static let TAG_IMAGE_ORIENTATION : Int32 = 0x0283

    public static let TAG_LANGUAGE_IDENTIFIER : Int32 = 0x0287

    public static let TAG_AUDIO_TYPE : Int32 = 0x0296

    public static let TAG_AUDIO_SAMPLING_RATE : Int32 = 0x0297

    public static let TAG_AUDIO_SAMPLING_RESOLUTION : Int32 = 0x0298

    public static let TAG_AUDIO_DURATION : Int32 = 0x0299

    public static let TAG_AUDIO_OUTCUE : Int32 = 0x029A

    public static let TAG_JOB_ID : Int32 = 0x02B8

    public static let TAG_MASTER_DOCUMENT_ID : Int32 = 0x02B9

    public static let TAG_SHORT_DOCUMENT_ID : Int32 = 0x02BA

    public static let TAG_UNIQUE_DOCUMENT_ID : Int32 = 0x02BB

    public static let TAG_OWNER_ID : Int32 = 0x02BC

    public static let TAG_OBJECT_PREVIEW_FILE_FORMAT : Int32 = 0x02C8

    public static let TAG_OBJECT_PREVIEW_FILE_FORMAT_VERSION : Int32 = 0x02C9

    public static let TAG_OBJECT_PREVIEW_DATA : Int32 = 0x02CA

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_ENVELOPE_RECORD_VERSION, "Enveloped Record Version")
        _tagNameMap.add(TAG_DESTINATION, "Destination")
        _tagNameMap.add(TAG_FILE_FORMAT, "File Format")
        _tagNameMap.add(TAG_FILE_VERSION, "File Version")
        _tagNameMap.add(TAG_SERVICE_ID, "Service Identifier")
        _tagNameMap.add(TAG_ENVELOPE_NUMBER, "Envelope Number")
        _tagNameMap.add(TAG_PRODUCT_ID, "Product Identifier")
        _tagNameMap.add(TAG_ENVELOPE_PRIORITY, "Envelope Priority")
        _tagNameMap.add(TAG_DATE_SENT, "Date Sent")
        _tagNameMap.add(TAG_TIME_SENT, "Time Sent")
        _tagNameMap.add(TAG_CODED_CHARACTER_SET, "Coded Character Set")
        _tagNameMap.add(TAG_UNIQUE_OBJECT_NAME, "Unique Object Name")
        _tagNameMap.add(TAG_ARM_IDENTIFIER, "ARM Identifier")
        _tagNameMap.add(TAG_ARM_VERSION, "ARM Version")
        _tagNameMap.add(TAG_APPLICATION_RECORD_VERSION, "Application Record Version")
        _tagNameMap.add(TAG_OBJECT_TYPE_REFERENCE, "Object Type Reference")
        _tagNameMap.add(TAG_OBJECT_ATTRIBUTE_REFERENCE, "Object Attribute Reference")
        _tagNameMap.add(TAG_OBJECT_NAME, "Object Name")
        _tagNameMap.add(TAG_EDIT_STATUS, "Edit Status")
        _tagNameMap.add(TAG_EDITORIAL_UPDATE, "Editorial Update")
        _tagNameMap.add(TAG_URGENCY, "Urgency")
        _tagNameMap.add(TAG_SUBJECT_REFERENCE, "Subject Reference")
        _tagNameMap.add(TAG_CATEGORY, "Category")
        _tagNameMap.add(TAG_SUPPLEMENTAL_CATEGORIES, "Supplemental Category(s)")
        _tagNameMap.add(TAG_FIXTURE_ID, "Fixture Identifier")
        _tagNameMap.add(TAG_KEYWORDS, "Keywords")
        _tagNameMap.add(TAG_CONTENT_LOCATION_CODE, "Content Location Code")
        _tagNameMap.add(TAG_CONTENT_LOCATION_NAME, "Content Location Name")
        _tagNameMap.add(TAG_RELEASE_DATE, "Release Date")
        _tagNameMap.add(TAG_RELEASE_TIME, "Release Time")
        _tagNameMap.add(TAG_EXPIRATION_DATE, "Expiration Date")
        _tagNameMap.add(TAG_EXPIRATION_TIME, "Expiration Time")
        _tagNameMap.add(TAG_SPECIAL_INSTRUCTIONS, "Special Instructions")
        _tagNameMap.add(TAG_ACTION_ADVISED, "Action Advised")
        _tagNameMap.add(TAG_REFERENCE_SERVICE, "Reference Service")
        _tagNameMap.add(TAG_REFERENCE_DATE, "Reference Date")
        _tagNameMap.add(TAG_REFERENCE_NUMBER, "Reference Number")
        _tagNameMap.add(TAG_DATE_CREATED, "Date Created")
        _tagNameMap.add(TAG_TIME_CREATED, "Time Created")
        _tagNameMap.add(TAG_DIGITAL_DATE_CREATED, "Digital Date Created")
        _tagNameMap.add(TAG_DIGITAL_TIME_CREATED, "Digital Time Created")
        _tagNameMap.add(TAG_ORIGINATING_PROGRAM, "Originating Program")
        _tagNameMap.add(TAG_PROGRAM_VERSION, "Program Version")
        _tagNameMap.add(TAG_OBJECT_CYCLE, "Object Cycle")
        _tagNameMap.add(TAG_BY_LINE, "By-line")
        _tagNameMap.add(TAG_BY_LINE_TITLE, "By-line Title")
        _tagNameMap.add(TAG_CITY, "City")
        _tagNameMap.add(TAG_SUB_LOCATION, "Sub-location")
        _tagNameMap.add(TAG_PROVINCE_OR_STATE, "Province/State")
        _tagNameMap.add(TAG_COUNTRY_OR_PRIMARY_LOCATION_CODE, "Country/Primary Location Code")
        _tagNameMap.add(TAG_COUNTRY_OR_PRIMARY_LOCATION_NAME, "Country/Primary Location Name")
        _tagNameMap.add(TAG_ORIGINAL_TRANSMISSION_REFERENCE, "Original Transmission Reference")
        _tagNameMap.add(TAG_HEADLINE, "Headline")
        _tagNameMap.add(TAG_CREDIT, "Credit")
        _tagNameMap.add(TAG_SOURCE, "Source")
        _tagNameMap.add(TAG_COPYRIGHT_NOTICE, "Copyright Notice")
        _tagNameMap.add(TAG_CONTACT, "Contact")
        _tagNameMap.add(TAG_CAPTION, "Caption/Abstract")
        _tagNameMap.add(TAG_LOCAL_CAPTION, "Local Caption")
        _tagNameMap.add(TAG_CAPTION_WRITER, "Caption Writer/Editor")
        _tagNameMap.add(TAG_RASTERIZED_CAPTION, "Rasterized Caption")
        _tagNameMap.add(TAG_IMAGE_TYPE, "Image Type")
        _tagNameMap.add(TAG_IMAGE_ORIENTATION, "Image Orientation")
        _tagNameMap.add(TAG_LANGUAGE_IDENTIFIER, "Language Identifier")
        _tagNameMap.add(TAG_AUDIO_TYPE, "Audio Type")
        _tagNameMap.add(TAG_AUDIO_SAMPLING_RATE, "Audio Sampling Rate")
        _tagNameMap.add(TAG_AUDIO_SAMPLING_RESOLUTION, "Audio Sampling Resolution")
        _tagNameMap.add(TAG_AUDIO_DURATION, "Audio Duration")
        _tagNameMap.add(TAG_AUDIO_OUTCUE, "Audio Outcue")
        _tagNameMap.add(TAG_JOB_ID, "Job Identifier")
        _tagNameMap.add(TAG_MASTER_DOCUMENT_ID, "Master Document Identifier")
        _tagNameMap.add(TAG_SHORT_DOCUMENT_ID, "Short Document Identifier")
        _tagNameMap.add(TAG_UNIQUE_DOCUMENT_ID, "Unique Document Identifier")
        _tagNameMap.add(TAG_OWNER_ID, "Owner Identifier")
        _tagNameMap.add(TAG_OBJECT_PREVIEW_FILE_FORMAT, "Object Data Preview File Format")
        _tagNameMap.add(TAG_OBJECT_PREVIEW_FILE_FORMAT_VERSION, "Object Data Preview File Format Version")
        _tagNameMap.add(TAG_OBJECT_PREVIEW_DATA, "Object Data Preview Data")
    }

    public init() {
        super()
        this.setDescriptor(IptcDescriptor(this))
    }

    public override func getName(): String {
        return "IPTC"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getKeywords(): Array<String> {
        return getStringArray(TAG_KEYWORDS).getOrThrow()
    }

    public func getDateSent(): DateTime {
        return getDate(TAG_DATE_SENT, TAG_TIME_SENT)
    }

    public func getReleaseDate(): DateTime {
        return getDate(TAG_RELEASE_DATE, TAG_RELEASE_TIME)
    }

    public func getExpirationDate(): DateTime {
        return getDate(TAG_EXPIRATION_DATE, TAG_EXPIRATION_TIME)
    }

    public func getDateCreated(): DateTime {
        return getDate(TAG_DATE_CREATED, TAG_TIME_CREATED)
    }

    public func getDigitalDateCreated(): DateTime {
        return getDate(TAG_DIGITAL_DATE_CREATED, TAG_DIGITAL_TIME_CREATED)
    }

    private func getDate(dateTagType: Int32, timeTagType: Int32): DateTime {
        let date:String = getString(dateTagType).getOrThrow()
        let time:String = getString(timeTagType).getOrThrow()
        let pattern = "yyyyMMddHHmmssZ"
        return DateTime.parse(date+time, pattern)
    }
}
