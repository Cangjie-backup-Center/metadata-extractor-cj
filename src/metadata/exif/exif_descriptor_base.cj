/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public abstract class ExifDescriptorBase<Directory> <: TagDescriptor<Directory>{
    private let _allowDecimalRepresentationOfRationals = true

    public init(directory: Directory) {
        super(directory)
    }

    public open func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case 0x0001 => return getInteropIndexDescription()
            case 0x0002 => return getInteropVersionDescription()
            case 0x00FE => return getNewSubfileTypeDescription()
            case 0x00FF => return getSubfileTypeDescription()
            case 0x0100 => return getImageWidthDescription()
            case 0x0101 => return getImageHeightDescription()
            case 0x0102 => return getBitsPerSampleDescription()
            case 0x0103 => return getCompressionDescription()
            case 0x0106 => return getPhotometricInterpretationDescription()
            case 0x0107 => return getThresholdingDescription()
            case 0x010A => return getFillOrderDescription()
            case 0x0112 => return getOrientationDescription()
            case 0x0115 => return getSamplesPerPixelDescription()
            case 0x0116 => return getRowsPerStripDescription()
            case 0x0117 => return getStripByteCountsDescription()
            case 0x011A => return getXResolutionDescription()
            case 0x011B => return getYResolutionDescription()
            case 0x011C => return getPlanarConfigurationDescription()
            case 0x0128 => return getResolutionDescription()
            case 0x0200 => return getJpegProcDescription()
            case 0x0212 => return getYCbCrSubsamplingDescription()
            case 0x0213 => return getYCbCrPositioningDescription()
            case 0x0214 => return getReferenceBlackWhiteDescription()
            case 0x828E => return getCfaPattern2Description()
            case 0x829A => return getExposureTimeDescription()
            case 0x829D => return getFNumberDescription()
            case 0x8822 => return getExposureProgramDescription()
            case 0x8827 => return getIsoEquivalentDescription()
            case 0x8830 => return getSensitivityTypeRangeDescription()
            case 0x9000 => return getExifVersionDescription()
            case 0x9101 => return getComponentConfigurationDescription()
            case 0x9102 => return getCompressedAverageBitsPerPixelDescription()
            case 0x9201 => return getShutterSpeedDescription()
            case 0x9202 => return getApertureValueDescription()
            case 0x9203 => return getBrightnessValueDescription()
            case 0x9204 => return getExposureBiasDescription()
            case 0x9205 => return getMaxApertureValueDescription()
            case 0x9206 => return getSubjectDistanceDescription()
            case 0x9207 => return getMeteringModeDescription()
            case 0x9208 => return getWhiteBalanceDescription()
            case 0x9209 => return getFlashDescription()
            case 0x920A => return getFocalLengthDescriptionDe()
            case 0x9286 => return getUserCommentDescription()
            case 0x9400 => return getTemperatureDescription()
            case 0x9401 => return getHumidityDescription()
            case 0x9402 => return getPressureDescription()
            case 0x9403 => return getWaterDepthDescription()
            case 0x9404 => return getAccelerationDescription()
            case 0x9405 => return getCameraElevationAngleDescription()
            case 0x9C9B => return getWindowsTitleDescription()
            case 0x9C9C => return getWindowsCommentDescription()
            case 0x9C9D => return getWindowsAuthorDescription()
            case 0x9C9E => return getWindowsKeywordsDescription()
            case 0x9C9F => return getWindowsSubjectDescription()
            case 0xA000 => return getFlashPixVersionDescription()
            case 0xA001 => return getColorSpaceDescription()
            case 0xA002 => return getExifImageWidthDescription()
            case 0xA003 => return getExifImageHeightDescription()
            case 0xA20E => return getFocalPlaneXResolutionDescription()
            case 0xA20F => return getFocalPlaneYResolutionDescription()
            case 0xA210 => return getFocalPlaneResolutionUnitDescription()
            case 0xA217 => return getSensingMethodDescription()
            case 0xA300 => return getFileSourceDescription()
            case 0xA301 => return getSceneTypeDescription()
            case 0xA302 => return getCfaPatternDescription()
            case 0xA401 => return getCustomRenderedDescription()
            case 0xA402 => return getExposureModeDescription()
            case 0xA403 => return getWhiteBalanceModeDescription()
            case 0xA404 => return getDigitalZoomRatioDescription()
            case 0xA405 => return get35mmFilmEquivFocalLengthDescription()
            case 0xA406 => return getSceneCaptureTypeDescription()
            case 0xA407 => return getGainControlDescription()
            case 0xA408 => return getContrastDescription()
            case 0xA409 => return getSaturationDescription()
            case 0xA40A => return getSharpnessDescription()
            case 0xA40C => return getSubjectDistanceRangeDescription()
            case 0xA432 => return getLensSpecificationDescription()
            case 0x0152 => return getExtraSamplesDescription()
            case 0x0153 => return getSampleFormatDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    public func getInteropIndexDescription():?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_INTEROP_INDEX)){
            if("R98" == value.trimAscii()){
                return "Recommended Exif Interoperability Rules (ExifR98)"
            }else{
                return "Unknown (${value})" 
            }
        }
        return None
    }

    public func getInteropVersionDescription(): ?String {
        return getVersionBytesDescription(ExifDirectoryConstant.TAG_INTEROP_VERSION, 2)
    }

    public func getNewSubfileTypeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_NEW_SUBFILE_TYPE, 0, "Full-resolution image", "Reduced-resolution image", "Single page of multi-page image", "Single page of multi-page reduced-resolution image", "Transparency mask", "Transparency mask of reduced-resolution image", "Transparency mask of multi-page image", "Transparency mask of reduced-resolution multi-page image")
    }

    public func getSubfileTypeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SUBFILE_TYPE, 1, "Full-resolution image", "Reduced-resolution image", "Single page of multi-page image")
    }

    public func getImageWidthDescription(): ?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_IMAGE_WIDTH)){
            return  "${value} pixels" 
        }
        return None
    }

    public func getImageHeightDescription(): ?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_IMAGE_HEIGHT)){
            return  "${value} pixels" 
        }
        return None
    }

    public func getBitsPerSampleDescription(): ?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_BITS_PER_SAMPLE)){
            return "${value} bits/component/pixel"
        }
        return None
    }

    public func getCompressionDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_COMPRESSION)){
            match (value) {
                case 1 => return "Uncompressed"
                case 2 => return "CCITT 1D"
                case 3 => return "T4/Group 3 Fax"
                case 4 => return "T6/Group 4 Fax"
                case 5 => return "LZW"
                case 6 => return "JPEG (old-style)"
                case 7 => return "JPEG"
                case 8 => return "Adobe Deflate"
                case 9 => return "JBIG B&W"
                case 10 => return "JBIG Color"
                case 99 => return "JPEG"
                case 262 => return "Kodak 262"
                case 32766 => return "Next"
                case 32767 => return "Sony ARW Compressed"
                case 32769 => return "Packed RAW"
                case 32770 => return "Samsung SRW Compressed"
                case 32771 => return "CCIRLEW"
                case 32772 => return "Samsung SRW Compressed 2"
                case 32773 => return "PackBits"
                case 32809 => return "Thunderscan"
                case 32867 => return "Kodak KDC Compressed"
                case 32895 => return "IT8CTPAD"
                case 32896 => return "IT8LW"
                case 32897 => return "IT8MP"
                case 32898 => return "IT8BL"
                case 32908 => return "PixarFilm"
                case 32909 => return "PixarLog"
                case 32946 => return "Deflate"
                case 32947 => return "DCS"
                case 34661 => return "JBIG"
                case 34676 => return "SGILog"
                case 34677 => return "SGILog24"
                case 34712 => return "JPEG 2000"
                case 34713 => return "Nikon NEF Compressed"
                case 34715 => return "JBIG2 TIFF FX"
                case 34718 => return "Microsoft Document Imaging (MDI) Binary Level Codec"
                case 34719 => return "Microsoft Document Imaging (MDI) Progressive Transform Codec"
                case 34720 => return "Microsoft Document Imaging (MDI) Vector"
                case 34892 => return "Lossy JPEG"
                case 65000 => return "Kodak DCR Compressed"
                case 65535 => return "Pentax PEF Compressed"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getPhotometricInterpretationDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_PHOTOMETRIC_INTERPRETATION)){
            match (value) {
                case 0 => return "WhiteIsZero"
                case 1 => return "BlackIsZero"
                case 2 => return "RGB"
                case 3 => return "RGB Palette"
                case 4 => return "Transparency Mask"
                case 5 => return "CMYK"
                case 6 => return "YCbCr"
                case 8 => return "CIELab"
                case 9 => return "ICCLab"
                case 10 => return "ITULab"
                case 32803 => return "Color Filter Array"
                case 32844 => return "Pixar LogL"
                case 32845 => return "Pixar LogLuv"
                case 32892 => return "Linear Raw"
                case _ => return "Unknown colour space"
            }
        }
        return None
    }

    public func getThresholdingDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_THRESHOLDING, 1, "No dithering or halftoning", "Ordered dither or halftone", "Randomized dither")
    }

    public func getFillOrderDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_FILL_ORDER, 1, "Normal", "Reversed")
    }

    public func getOrientationDescription(): ?String {
        return super.getOrientationDescription(ExifDirectoryConstant.TAG_ORIENTATION)
    }

    public func getSamplesPerPixelDescription(): ?String {
        let value = _directory.getString(ExifDirectoryConstant.TAG_SAMPLES_PER_PIXEL)
        if(let Some(v) <- value){
            return "${v} samples/pixel" 
        }
        return None
    }

    public func getRowsPerStripDescription(): ?String {
        let value = _directory.getString(ExifDirectoryConstant.TAG_ROWS_PER_STRIP)
        if(let Some(v) <- value){
            return "${v} rows/strip" 
        }
        return None
    }

    public func getStripByteCountsDescription(): ?String {
        let value = _directory.getString(ExifDirectoryConstant.TAG_STRIP_BYTE_COUNTS)
        if(let Some(v) <- value){
            return "${v} bytes" 
        }
        return None
    }

    public func getXResolutionDescription(): ?String {
        let value = _directory.getRational(ExifDirectoryConstant.TAG_X_RESOLUTION)
        if(let Some(v) <- value){
            let unit = getResolutionDescription()
            let valueSimple:String = v.toSimpleString(_allowDecimalRepresentationOfRationals)
            var unitValue:String = "unit"
            if(let Some(v) <- unit){
                unitValue = v.toAsciiLower()
            }
            return "${valueSimple.toString()} dots per ${unitValue}"
            }
        return None
    }

    public func getYResolutionDescription(): ?String {
        let value = _directory.getRational(ExifDirectoryConstant.TAG_Y_RESOLUTION)
        if(let Some(v) <- value){
            let unit = getResolutionDescription()
            let valueSimple:String = v.toSimpleString(_allowDecimalRepresentationOfRationals)
            var unitValue:String = "unit"
            if(let Some(v) <- unit){
                unitValue = v.toAsciiLower()
            }
            return "${valueSimple.toString()} dots per ${unitValue}"
            }
        return None
    }

    public func getPlanarConfigurationDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_PLANAR_CONFIGURATION, 1, "Chunky (contiguous for each subsampling pixel)", "Separate (Y-plane/Cb-plane/Cr-plane format)")
    }

    public func getResolutionDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_RESOLUTION_UNIT, 1, "(No unit)", "Inch", "cm")
    }

    public func getJpegProcDescription(): ?String {
        let value = _directory.getInteger(ExifDirectoryConstant.TAG_JPEG_PROC)
        if(let Some(v) <- value){
            match (v) {
                case 1 => return "Baseline"
                case 14 => return "Lossless"
                case _ => return "Unknown (${v})"
            }
        }
        return None
    }

    public func getYCbCrSubsamplingDescription(): ?String {
        let positionsOp = _directory.getIntArray(ExifDirectoryConstant.TAG_YCBCR_SUBSAMPLING)
        if(let Some(positions) <- positionsOp){
            if (positions.size < 2) {
                return None
            }
            if (positions[0] == 2 && positions[1] == 1) {
                return "YCbCr4:2:2"
            } else {
                if (positions[0] == 2 && positions[1] == 2) {
                    return "YCbCr4:2:0"
                } else {
                    return "(Unknown)"
                }
            }
        }
        return None
    }

    public func getYCbCrPositioningDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_YCBCR_POSITIONING, 1, "Center of pixel array", "Datum point")
    }

    public func getReferenceBlackWhiteDescription(): ?String {
        var intsOp = _directory.getIntArray(ExifDirectoryConstant.TAG_REFERENCE_BLACK_WHITE)
        if(let Some(intsValue) <- intsOp){
            var ints:Array<Int32> = intsValue
            if (ints.size < 6) {
                let obj = _directory.getObject(ExifDirectoryConstant.TAG_REFERENCE_BLACK_WHITE)
                if(!(obj is Unit) && let Some(longs) <- (obj as Array<Int32>)){
                    if(longs.size < 6){
                        return None
                    }
                    ints = Array<Int32>(longs.size,repeat:0)
                    for(i in 0..longs.size){
                        ints[i] = Int32(longs[i])
                    }
                } else {
                    return None
                }
            }
            let blackR = ints[0]
            let whiteR = ints[1]
            let blackG = ints[2]
            let whiteG = ints[3]
            let blackB = ints[4]
            let whiteB = ints[5]
            return "[${blackR},${blackG},${blackB}] [${whiteR},${whiteG},${whiteB}]"
        }
        return None

    }

    public func getCfaPattern2Description(): ?String {
        let valuesOp = _directory.getByteArray(ExifDirectoryConstant.TAG_CFA_PATTERN_2)
        if(let Some(values) <- valuesOp){
            let repeatPatternOp = _directory.getIntArray(ExifDirectoryConstant.TAG_CFA_REPEAT_PATTERN_DIM)
            if (let Some(repeatPattern) <- repeatPatternOp && repeatPattern.size == 2 && values.size == Int64(repeatPattern[0] * repeatPattern[1])) {
                let intpattern:Array<Int32> = Array<Int32>(2 + values.size) { _ => 0 }
                intpattern[0] = repeatPattern[0]
                intpattern[1] = repeatPattern[1]
                for (i in 0..values.size) {
                    intpattern[i + 2] = Int32(values[i] & 0xFF)
                }
                return formatCFAPattern(intpattern)
            }
            return "Unknown Pattern (${super.getDescription(ExifDirectoryConstant.TAG_CFA_PATTERN_2)})"
        }
        return None
    }

    private static func formatCFAPattern(pattern: Array<Int32>): ?String {
        if (pattern.size < 2) {
            return "<truncated data>"
        }
        if (pattern[0] == 0 && pattern[1] == 0) {
            return "<zero pattern size>"
        }
        let end = 2 + pattern[0] * pattern[1]
        if (Int64(end) > pattern.size) {
            return "<invalid pattern size>"
        }
        let cfaColors: Array<String> = ["Red", "Green", "Blue", "Cyan", "Magenta", "Yellow", "White"]
        var ret:StringBuilder = StringBuilder()
        ret.append("[")
        for (pos in 2..end) {
            if (Int64(pattern[Int64(pos)]) <= cfaColors.size - 1) {
                var inx:Int64 = Int64(pattern[Int64(pos)])
                ret.append(cfaColors[inx])
            } else {
                ret.append("Unknown")
            }
            if ((pos - 2) % pattern[1] == 0) {
                ret.append(",")
            } else {
                if (pos != end - 1) {
                    ret.append("][")
                }
            }
        }
        ret.append("]")
        return ret.toString()
    }

    public func getExposureTimeDescription(): ?String {
        let valueOp = _directory.getString(ExifDirectoryConstant.TAG_EXPOSURE_TIME)
        if(let Some(value) <- valueOp){
            return "${value} sec"
        }
        return None
    }

    public func getFNumberDescription(): ?String {
        let valueOp = _directory.getRational(ExifDirectoryConstant.TAG_FNUMBER)
        if(let Some(value) <- valueOp){
            return getFStopDescription(value.doubleValue())
        }
        return None
    }

    public func getExposureProgramDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_EXPOSURE_PROGRAM, 1, "Manual control", "Program normal", "Aperture priority", "Shutter priority", "Program creative (slow program)", "Program action (high-speed program)", "Portrait mode", "Landscape mode")
    }

    public func getIsoEquivalentDescription(): ?String {
        let isoEquivOp = _directory.getInteger(ExifDirectoryConstant.TAG_ISO_EQUIVALENT)
        if(let Some(isoEquiv) <- isoEquivOp){
            return "${isoEquiv}"
        }
        return None
    }

    public func getSensitivityTypeRangeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SENSITIVITY_TYPE, ["Unknown", "Standard Output Sensitivity", "Recommended Exposure Index", "ISO Speed", "Standard Output Sensitivity and Recommended Exposure Index", "Standard Output Sensitivity and ISO Speed", "Recommended Exposure Index and ISO Speed", "Standard Output Sensitivity, Recommended Exposure Index and ISO Speed"])
    }

    public func getExifVersionDescription(): ?String {
        return getVersionBytesDescription(ExifDirectoryConstant.TAG_EXIF_VERSION, 2)
    }

    public func getComponentConfigurationDescription(): ?String {
        let componentsOp = _directory.getIntArray(ExifDirectoryConstant.TAG_COMPONENTS_CONFIGURATION)
        if(let Some(components) <- componentsOp){
            let componentStrings: Array<String> = ["", "Y", "Cb", "Cr", "R", "G", "B"]
            let componentConfig = StringBuilder()
            for (i in 0..min(4, components.size)) {
                let j = components[i]
                if (j > 0 && j < 7) {
                    componentConfig.append(componentStrings[Int64(j)])
                }
            }
            return componentConfig.toString()
        }
        return None
    }

    public func getCompressedAverageBitsPerPixelDescription(): ?String {
        let valueOp = _directory.getRational(ExifDirectoryConstant.TAG_COMPRESSED_AVERAGE_BITS_PER_PIXEL)
        if(let Some(value) <- valueOp){
            let ratio:String = value.toSimpleString(_allowDecimalRepresentationOfRationals)
            if(value.isInteger() && value.intValue() == 1){
                return "${ratio} bit/pixel"
            }
            return "${ratio} bits/pixel"
        }
        return None
    }

    public func getShutterSpeedDescription(): ?String {
        return super.getShutterSpeedDescription(ExifDirectoryConstant.TAG_SHUTTER_SPEED)
    }

    public func getApertureValueDescription(): ?String {
        let apertureOp = _directory.getRational(ExifDirectoryConstant.TAG_APERTURE)
        if(let Some(aperture) <- apertureOp){
            let fStop = PhotographicConversions.apertureToFStop(aperture.doubleValue())
            return getFStopDescription(fStop)
        }
        return None
    }

    public func getBrightnessValueDescription(): ?String {
        let valueOp = _directory.getRational(ExifDirectoryConstant.TAG_BRIGHTNESS_VALUE)
        if(let Some(value) <- valueOp) {
            if (value.getNumerator() == -1) {
                return "Unknown"
            }
            return OtherUtil.decimalFormatMath(value.doubleValue(), "0.##")
        }
        return None
    }

    public func getExposureBiasDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_EXPOSURE_BIAS)){
            return (value.toSimpleString(true)) + " EV"
        }
        return None
        
    }

    public func getMaxApertureValueDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_MAX_APERTURE)){
            return getFStopDescription(PhotographicConversions.apertureToFStop(value.doubleValue()))
        }
        return None

    }

    public func getSubjectDistanceDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_SUBJECT_DISTANCE)){
            if (value.getNumerator() == 0xFFFFFFFF) {
                return "Infinity"
            }
            if (value.getNumerator() == 0) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.###") + " metres"
        }
        return None
    }

    public func getMeteringModeDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_METERING_MODE)){
            match (value) {
                case 0 => return "Unknown"
                case 1 => return "Average"
                case 2 => return "Center weighted average"
                case 3 => return "Spot"
                case 4 => return "Multi-spot"
                case 5 => return "Multi-segment"
                case 6 => return "Partial"
                case 255 => return "(Other)"
                case _ => return "Unknown (${value})"
            }
        }
        return None
    }

    public func getWhiteBalanceDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_WHITE_BALANCE)){
            return getWhiteBalanceDescriptions(value)
        }
        return None
    }

    protected static func getWhiteBalanceDescriptions(value: Int32): String {
        match (value) {
            case 0 => return "Unknown"
            case 1 => return "Daylight"
            case 2 => return "Florescent"
            case 3 => return "Tungsten (Incandescent)"
            case 4 => return "Flash"
            case 9 => return "Fine Weather"
            case 10 => return "Cloudy"
            case 11 => return "Shade"
            case 12 => return "Daylight Fluorescent"
            case 13 => return "Day White Fluorescent"
            case 14 => return "Cool White Fluorescent"
            case 15 => return "White Fluorescent"
            case 16 => return "Warm White Fluorescent"
            case 17 => return "Standard light A"
            case 18 => return "Standard light B"
            case 19 => return "Standard light C"
            case 20 => return "D55"
            case 21 => return "D65"
            case 22 => return "D75"
            case 23 => return "D50"
            case 24 => return "ISO Studio Tungsten"
            case 255 => return "Other"
            case _ => return "Unknown (" + value.toString() + ")"
        }
    }

    public func getFlashDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_FLASH)){
            let sb = StringBuilder()
            if ((value & 0x1) != 0) {
                sb.append("Flash fired")
            } else {
                sb.append("Flash did not fire")
            }
            if ((value & 0x4) != 0) {
                if ((value & 0x2) != 0) {
                    sb.append(", return detected")
                } else {
                    sb.append(", return not detected")
                }
            }
            if ((value & 0x10) != 0 && (value & 0x0F) != 0) {
                sb.append(", auto")
            }
            if ((value & 0x40) != 0) {
                sb.append(", red-eye reduction")
            }
            return sb.toString()
            }
        return None
    }

    public func getFocalLengthDescriptionDe():?String{
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_FOCAL_LENGTH)){
            return getFocalLengthDescriptionIn(value.doubleValue());
        }
        return None
    }

    public func getFocalLengthDescriptionIn(mm:Float64): String {
        return OtherUtil.decimalFormat(mm, "0.0") + " mm"
    }

    public func getUserCommentDescription(): ?String {
        return getEncodedTextDescription(ExifDirectoryConstant.TAG_USER_COMMENT)
    }

    public func getTemperatureDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_TEMPERATURE)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.0") + " °C"
            }
        return None
    }

    public func getHumidityDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_HUMIDITY)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.0") + " %"
        }
        return None
    }

    public func getPressureDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_PRESSURE)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.0") + " hPa"
        }
        return None
    }

    public func getWaterDepthDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_WATER_DEPTH)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.0") + " metres"
        }
        return None
    }

    public func getAccelerationDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_ACCELERATION)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.0##") + " mGal"
        }
        return None
    }

    public func getCameraElevationAngleDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_CAMERA_ELEVATION_ANGLE)){
            if (value.getDenominator() == 0xFFFFFFFF) {
                return "Unknown"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.##") + " degrees"
        }
        return None
    }

    private func getUnicodeDescription(tag: Int32): ?String {
        if(let Some(bytes) <- _directory.getByteArray(tag)){
            return OtherUtil.bytes2StringByChartSet(bytes,Charsets.UTF8).trimAscii()

        }
        return None
    }

    public func getWindowsTitleDescription(): ?String {
        return getUnicodeDescription(ExifDirectoryConstant.TAG_WIN_TITLE)
    }

    public func getWindowsCommentDescription(): ?String {
        return getUnicodeDescription(ExifDirectoryConstant.TAG_WIN_COMMENT)
    }

    public func getWindowsAuthorDescription(): ?String {
        return getUnicodeDescription(ExifDirectoryConstant.TAG_WIN_AUTHOR)
    }

    public func getWindowsKeywordsDescription(): ?String {
        return getUnicodeDescription(ExifDirectoryConstant.TAG_WIN_KEYWORDS)
    }

    public func getWindowsSubjectDescription(): ?String {
        return getUnicodeDescription(ExifDirectoryConstant.TAG_WIN_SUBJECT)
    }

    public func getFlashPixVersionDescription(): ?String {
        return getVersionBytesDescription(ExifDirectoryConstant.TAG_FLASHPIX_VERSION, 2)
    }

    public func getColorSpaceDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_COLOR_SPACE)){
            if (value == 1) {
                return "sRGB"
            }
            if (value == 65535) {
                return "Undefined"
            }
            return "Unknown ({${value}})"
        }
        return None
    }

    public func getExifImageWidthDescription(): ?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_EXIF_IMAGE_WIDTH)){
            return "${value} pixels"
        }
        return None
    }

    public func getExifImageHeightDescription(): ?String {
        if(let Some(value) <- _directory.getString(ExifDirectoryConstant.TAG_EXIF_IMAGE_HEIGHT)){
            return "${value} pixels"
        }
        return None

    }

    public func getFocalPlaneXResolutionDescription(): ?String {
        if(let Some(rational) <- _directory.getRational(ExifDirectoryConstant.TAG_FOCAL_PLANE_X_RESOLUTION)){
            if(let Some(unit) <- getFocalPlaneResolutionUnitDescription()){
                return (rational.getReciprocal().toSimpleString(_allowDecimalRepresentationOfRationals))+ " " + unit.toAsciiLower()
            }
            return  rational.getReciprocal().toSimpleString(_allowDecimalRepresentationOfRationals)
        }
        return None
    }

    public func getFocalPlaneYResolutionDescription(): ?String {
        if(let Some(rational) <- _directory.getRational(ExifDirectoryConstant.TAG_FOCAL_PLANE_Y_RESOLUTION)){
            if(let Some(unit) <- getFocalPlaneResolutionUnitDescription()){
                return (rational.getReciprocal().toSimpleString(_allowDecimalRepresentationOfRationals))+ " " + unit.toAsciiLower()
            }
            return  rational.getReciprocal().toSimpleString(_allowDecimalRepresentationOfRationals)
        }
        return None
    }

    public func getFocalPlaneResolutionUnitDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_FOCAL_PLANE_RESOLUTION_UNIT, 1, ["(No unit)", "Inches", "cm"])
    }

    public func getSensingMethodDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SENSING_METHOD, 1, ["(Not defined)", "One-chip color area sensor", "Two-chip color area sensor", "Three-chip color area sensor", "Color sequential area sensor", "", "Trilinear sensor", "Color sequential linear sensor"])
    }

    public func getFileSourceDescription(): ?String {
            return getIndexedDescription(ExifDirectoryConstant.TAG_FILE_SOURCE, 1, ["Film Scanner", "Reflection Print Scanner", "Digital Still Camera (DSC)"])
    }

    public func getSceneTypeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SCENE_TYPE, 1, ["Directly photographed image"])
    }

    public func getCfaPatternDescription(): ?String {
        return formatCFAPattern(decodeCfaPattern(ExifDirectoryConstant.TAG_CFA_PATTERN))
    }

    private func decodeCfaPattern(tagType: Int32): Array<Int32> {
        var ret: Array<Int32>
        if(let Some(values) <- _directory.getByteArray(tagType)){
            if (values.size < 4) {
                ret = Array<Int32>(values.size) { _ => 0 }
                do {
                    var i = 0
                    while (i < values.size) {
                        ret[i] = Int32(values[i])
                        i++
                    }
                } while (false)
                return ret
            }
            ret = Array<Int32>((values.size) - 2) { _ => 0 }
            try {
                let reader = ByteArrayReader(values)
                var item0 :Int16 = reader.getInt16(0)
                var item1 :Int16 = reader.getInt16(2)
                var copyArray = false
                let end :Int32 = 2 + Int32(item0 * item1)
                if (Int64(end) > values.size) {
                    reader.setMotorolaByteOrder(!reader.isMotorolaByteOrder())
                    item0 = reader.getInt16(0)
                    item1 = reader.getInt16(2)
                    if (values.size >= Int64(2 + Int32(item0 * item1))) {
                        copyArray = true
                    }
                } else {
                    copyArray = true
                }
                if (copyArray) {
                    ret[0] = Int32(item0)
                    ret[1] = Int32(item1)
                    do {
                        var i :Int32 = 4
                        while (Int64(i) < values.size) {
                            ret[Int64(i-2)] = Int32(reader.getInt8(i))
                            i++
                        }
                    } while (false)
                }
            } catch (ex: IOException) {
                _directory.addError("IO exception processing data: " + ex.message)
            }
            return ret
        }
        return []
    }

    public func getCustomRenderedDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_CUSTOM_RENDERED, ["Normal process", "Custom process"])
    }

    public func getExposureModeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_EXPOSURE_MODE, ["Auto exposure", "Manual exposure", "Auto bracket"])
    }

    public func getWhiteBalanceModeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_WHITE_BALANCE_MODE, ["Auto white balance", "Manual white balance"])
    }

    public func getDigitalZoomRatioDescription(): ?String {
        if(let Some(value) <- _directory.getRational(ExifDirectoryConstant.TAG_DIGITAL_ZOOM_RATIO)){
            if (value.getNumerator() == 0) {
                return "Digital zoom not used"
            }
            return OtherUtil.decimalFormat(value.doubleValue(), "0.#")
        }
        return None
    }

    public func get35mmFilmEquivFocalLengthDescription(): ?String {
        if(let Some(value) <- _directory.getInteger(ExifDirectoryConstant.TAG_35MM_FILM_EQUIV_FOCAL_LENGTH)){
            if (value == 0) {
                return "Unknown"
            }
            return getFocalLengthDescriptionIn(Float64(value))
        }
        return None
    }

    public func getSceneCaptureTypeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SCENE_CAPTURE_TYPE, ["Standard", "Landscape", "Portrait", "Night scene"])
    }

    public func getGainControlDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_GAIN_CONTROL, ["None", "Low gain up", "Low gain down", "High gain up", "High gain down"])
    }

    public func getContrastDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_CONTRAST, ["None", "Soft", "Hard"])
    }

    public func getSaturationDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SATURATION, ["None", "Low saturation", "High saturation"])
    }

    public func getSharpnessDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SHARPNESS, ["None", "Low", "Hard"])
    }

    public func getSubjectDistanceRangeDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_SUBJECT_DISTANCE_RANGE, ["Unknown", "Macro", "Close view", "Distant view"])
    }

    public func getLensSpecificationDescription(): ?String {
        return getLensSpecificationDescription(ExifDirectoryConstant.TAG_LENS_SPECIFICATION)
    }

    public func getExtraSamplesDescription(): ?String {
        return getIndexedDescription(ExifDirectoryConstant.TAG_EXTRA_SAMPLES, ["Unspecified", "Associated alpha", "Unassociated alpha"])
    }

    public func getSampleFormatDescription(): ?String {
        if(let Some(values) <- _directory.getIntArray(ExifDirectoryConstant.TAG_SAMPLE_FORMAT)){
            let sb = StringBuilder()
            for (value in values) {
                if (Int64(sb.size) > 0) {
                    sb.append(", ")
                }
                match (value) {
                    case 1 => sb.append("Unsigned")
                    case 2 => sb.append("Signed")
                    case 3 => sb.append("Float")
                    case 4 => sb.append("Undefined")
                    case 5 => sb.append("Complex int")
                    case 6 => sb.append("Complex float")
                    case _ => sb.append("Unknown (${value})")
                }
            }
            return sb.toString()
        }
        return None
    }
}
