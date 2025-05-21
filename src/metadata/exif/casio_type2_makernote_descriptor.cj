/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class CasioType2MakernoteDescriptor <: TagDescriptor<CasioType2MakernoteDirectory> {

    public init(directory: CasioType2MakernoteDirectory) {
        super(directory)
    }

    public override func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0002 => return getThumbnailDimensionsDescription()
            case 0x0003 => return getThumbnailSizeDescription()
            case 0x0004 => return getThumbnailOffsetDescription()
            case 0x0008 => return getQualityModeDescription()
            case 0x0009 => return getImageSizeDescription()
            case 0x000D => return getFocusMode1Description()
            case 0x0014 => return getIsoSensitivityDescription()
            case 0x0019 => return getWhiteBalance1Description()
            case 0x001D => return getFocalLengthDescriptions()
            case 0x001F => return getSaturationDescription()
            case 0x0020 => return getContrastDescription()
            case 0x0021 => return getSharpnessDescription()
            case 0x2000 => return getCasioPreviewThumbnailDescription()
            case 0x2011 => return getWhiteBalanceBiasDescription()
            case 0x2012 => return getWhiteBalance2Description()
            case 0x2022 => return getObjectDistanceDescription()
            case 0x2034 => return getFlashDistanceDescription()
            case 0x3000 => return getRecordModeDescription()
            case 0x3001 => return getSelfTimerDescription()
            case 0x3002 => return getQualityDescription()
            case 0x3003 => return getFocusMode2Description()
            case 0x3006 => return getTimeZoneDescription()
            case 0x3014 => return getCcdIsoSensitivityDescription()
            case 0x3015 => return getColourModeDescription()
            case 0x3016 => return getEnhancementDescription()
            case 0x3017 => return getFilterDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getFilterDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_FILTER, ["Off"])
    }

    public func getEnhancementDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_ENHANCEMENT, ["Off"])
    }

    public func getColourModeDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_COLOUR_MODE, ["Off"])
    }

    public func getCcdIsoSensitivityDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_CCD_ISO_SENSITIVITY, ["Off", "On"])
    }

    public func getTimeZoneDescription(): ?String {
        return _directory.getString(CasioType2MakernoteDirectory.TAG_TIME_ZONE)
    }

    public func getFocusMode2Description(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_FOCUS_MODE_2)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 1 => return "Fixation"
            case 6 => return "Multi-Area Focus"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getQualityDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_QUALITY, 3, ["Fine"])
    }

    public func getSelfTimerDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_SELF_TIMER, 1, ["Off"])
    }

    public func getRecordModeDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_RECORD_MODE, 2, ["Normal"])
    }

    public func getFlashDistanceDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_FLASH_DISTANCE, ["Off"])
    }

    public func getObjectDistanceDescription(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_OBJECT_DISTANCE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return "${value}" + " mm"
    }

    public func getWhiteBalance2Description(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_WHITE_BALANCE_2)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "Manual"
            case 1 => return "Auto"
            case 4 => return "Flash"
            case 12 => return "Flash"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getWhiteBalanceBiasDescription(): ?String {
        return _directory.getString(CasioType2MakernoteDirectory.TAG_WHITE_BALANCE_BIAS)
    }

    public func getCasioPreviewThumbnailDescription(): ?String {
        let bytees = _directory.getByteArray(CasioType2MakernoteDirectory.TAG_PREVIEW_THUMBNAIL)
        if (bytees.isNone()) {
            return None
        }
        let bytes = bytees.getOrThrow()
        return "<" + "${bytes.size}" + " bytes of image data>"
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_SHARPNESS, ["-1", "Normal", "+1"])
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_CONTRAST, ["-1", "Normal", "+1"])
    }

    public func getSaturationDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_SATURATION, ["-1", "Normal", "+1"])
    }

    public func getFocalLengthDescriptions(): ?String {
        let values = _directory.getDoubleObject(CasioType2MakernoteDirectory.TAG_FOCAL_LENGTH)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return  TagDescriptor<CasioType2MakernoteDirectory>.getFocalLengthDescription(value / 10.0)
    }

    public func getWhiteBalance1Description(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_WHITE_BALANCE_1, ["Auto", "Daylight", "Shade", "Tungsten", "Florescent", "Manual"])
    }

    public func getIsoSensitivityDescription(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_ISO_SENSITIVITY)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 3 => return "50"
            case 4 => return "64"
            case 6 => return "100"
            case 9 => return "200"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getFocusMode1Description(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_FOCUS_MODE_1, ["Normal", "Macro"])
    }

    public func getImageSizeDescription(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_IMAGE_SIZE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        match (value) {
            case 0 => return "640 x 480 pixels"
            case 4 => return "1600 x 1200 pixels"
            case 5 => return "2048 x 1536 pixels"
            case 20 => return "2288 x 1712 pixels"
            case 21 => return "2592 x 1944 pixels"
            case 22 => return "2304 x 1728 pixels"
            case 36 => return "3008 x 2008 pixels"
            case _ => return "Unknown (" + "${value}" + ")"
        }
    }

    public func getQualityModeDescription(): ?String {
        return getIndexedDescription(CasioType2MakernoteDirectory.TAG_QUALITY_MODE, 1, ["Fine", "Super Fine"])
    }

    public func getThumbnailOffsetDescription(): ?String {
        return _directory.getString(CasioType2MakernoteDirectory.TAG_THUMBNAIL_OFFSET)
    }

    public func getThumbnailSizeDescription(): ?String {
        let values = _directory.getInteger(CasioType2MakernoteDirectory.TAG_THUMBNAIL_SIZE)
        if (values.isNone()) {
            return None
        }
        let value = values.getOrThrow()
        return "${value}" + " bytes"
    }

    public func getThumbnailDimensionsDescription(): ?String {
        let dimensions = _directory.getIntArray(CasioType2MakernoteDirectory.TAG_THUMBNAIL_DIMENSIONS)
        if (dimensions.isNone() || dimensions.getOrThrow().size != 2) {
            return _directory.getString(CasioType2MakernoteDirectory.TAG_THUMBNAIL_DIMENSIONS)
        }
        let dimension = dimensions.getOrThrow()
        return "${dimension[0]}" + " x " + "${dimension[1]}" + " pixels"
    }
}
