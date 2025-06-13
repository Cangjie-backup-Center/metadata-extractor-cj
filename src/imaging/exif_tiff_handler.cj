/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
import std.unicode.UnicodeStringExtension

public open class ExifTiffHandler <: DirectoryTiffHandler {
    private let _exifStartOffset: Int32

    public init(metadata: Metadata, parentDirectory: ?Directory, exifStartOffset: Int32) {
        super(metadata, parentDirectory)
        _exifStartOffset = exifStartOffset
    }

    public func setTiffMarker(marker: Int32): Unit {
        let standardTiffMarker:Int32 = 0x002A
        let olympusRawTiffMarker:Int32 = 0x4F52
        let olympusRawTiffMarker2:Int32 = 0x5352
        let panasonicRawTiffMarker:Int32 = 0x0055
        match (marker) {
            case 0x002A | 0x4F52 | 0x5352 => pushDirectory(ExifIFD0Directory())
            case 0x0055 => pushDirectory(PanasonicRawIFD0Directory())
            case _ => throw  TiffProcessingException("Unexpected TIFF marker: ${marker}")
        }
    }

    public func tryEnterSubIfd(tagId: Int32): Bool {
        if (tagId == ExifDirectoryConstant.TAG_SUB_IFD_OFFSET) {
            pushDirectory(ExifSubIFDDirectory())
            return true
        }
        if(let Some(v) <- _currentDirectory){
            if (v.getClassName() != "ExifIFD0Directory"  && v.getClassName() != "PanasonicRawIFD0Directory") {
                if (v.getClassName() == "ExifSubIFDDirectory") {
                        if (tagId == ExifSubIFDDirectory.TAG_INTEROP_OFFSET) {
                            pushDirectory(ExifInteropDirectory())
                            return true
                        }
                } else if (v.getClassName() == "OlympusMakernoteDirectory") {
                        match (tagId) {
                            case 0x2010 => 
                                pushDirectory(OlympusEquipmentMakernoteDirectory()) 
                                return true
                            case 0x2020 => 
                                pushDirectory(OlympusCameraSettingsMakernoteDirectory())
                                return true
                            case 0x2030 => 
                                pushDirectory(OlympusRawDevelopmentMakernoteDirectory())
                                return true
                            case 0x2031 => 
                                pushDirectory(OlympusRawDevelopment2MakernoteDirectory())
                                return true
                            case 0x2040 => 
                                pushDirectory(OlympusImageProcessingMakernoteDirectory())
                                return true
                            case 0x2050 => 
                                pushDirectory(OlympusFocusInfoMakernoteDirectory())
                                return true
                            case 0x3000 => 
                                pushDirectory(OlympusRawInfoMakernoteDirectory())
                                return true
                            case 0x4000 => 
                                pushDirectory(OlympusMakernoteDirectory())
                                return true
                            case _ => ()
                        }
                }
            }else{
                if (tagId == ExifIFD0Directory.TAG_EXIF_SUB_IFD_OFFSET) {
                    pushDirectory(ExifSubIFDDirectory())
                    return true
                }
                if (tagId == ExifIFD0Directory.TAG_GPS_INFO_OFFSET) {
                    pushDirectory(GpsDirectory())
                    return true
                }
            }
        }
        return false
    }

    public func hasFollowerIfd(): Bool {
        if(let Some(v) <- this._currentDirectory){
            if (v.getClassName() != "ExifIFD0Directory"  && v.getClassName() != "ExifImageDirectory") {
                return v.getClassName() == "ExifThumbnailDirectory"
            }else{
                if (v.containsTag(ExifDirectoryBase.TAG_PAGE_NUMBER)) {
                    pushDirectory(ExifImageDirectory())
                } else {
                    pushDirectory(ExifThumbnailDirectory(_exifStartOffset)) 
                } 
                return true 
            }
        }
        return false
    }

    public func tryCustomProcessFormat(tagId: Int32, formatCode: Int32, componentCount: Int64): ?Int64 {
        if (formatCode == 13) {
            return componentCount * 4
        }
        if (formatCode == 0) {
            return 0
        }
        return None
    }

    public open func customProcessTag(tagOffset: Int32, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: Int32, reader: RandomAccessReader, tagId: Int32, byteCount: Int32): ?Bool {
        // println("customProcessTag: ${tagId}")
        if (_currentDirectory.isNone()) {
            throw Exception("No current directory")
        }
        if(let Some(v) <- _currentDirectory){
            // println("customProcessTag: ${v.getClassName()}")
            if (tagId == 0) {
                if (v.containsTag(tagId)) {
                    return false
                }
                if (byteCount == 0) {
                    return true
                }
            }
            if (tagId == ExifSubIFDDirectory.TAG_MAKERNOTE && v.getClassName() == "ExifSubIFDDirectory") {
                return processMakernote(tagOffset, processedIfdOffsets, tiffHeaderOffset, reader)
            }else if (tagId == ExifSubIFDDirectory.TAG_IPTC_NAA && v.getClassName() == "ExifIFD0Directory") {
                if (Int64(reader.getInt8(tagOffset)) == 0x1c) {
                    let iptcBytes = reader.getBytes(tagOffset, byteCount)
                    IptcReader().extract(SequentialByteArrayReader(iptcBytes), _metadata, Int64(iptcBytes.size), v)
                    return true
                }
                return false
            }else if (tagId == ExifSubIFDDirectory.TAG_INTER_COLOR_PROFILE) {
                let iccBytes = reader.getBytes(tagOffset, byteCount)
                IccReader().extract(ByteArrayReader(iccBytes), _metadata, v)
                return true
            }else if (tagId == ExifSubIFDDirectory.TAG_PHOTOSHOP_SETTINGS && v.getClassName() == "ExifIFD0Directory") {
                let photoshopBytes = reader.getBytes(tagOffset, byteCount)
                PhotoshopReader().extract(SequentialByteArrayReader(photoshopBytes), Int64(photoshopBytes.size), _metadata, v)
                return true
            }
            if (tagId != ExifSubIFDDirectory.TAG_APPLICATION_NOTES || (v.getClassName() != "ExifIFD0Directory" && v.getClassName() != "ExifSubIFDDirectory")) {
                if (tagId == AppleMakernoteDirectory.TAG_RUN_TIME && v.getClassName() == "AppleMakernoteDirectory") {
                    let bytes = reader.getBytes(tagOffset, byteCount)
                    // AppleRunTimeReader().extract(bytes, _metadata, v)
                    return true
                }else if (handlePrintIM(v, tagId)) {
                    // let printIMDirectory = PrintIMDirectory()
                    // printIMDirectory.setParent(v)
                    // _metadata.addDirectory(printIMDirectory)
                    // processPrintIM(printIMDirectory, tagOffset, reader, byteCount)
                    return true
                }else{
                    if (v.getClassName() == "OlympusMakernoteDirectory") {
                        match (tagId) {
                            case 0x2010 => 
                                pushDirectory(OlympusEquipmentMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x2020 => 
                                pushDirectory(OlympusCameraSettingsMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x2030 => 
                                pushDirectory(OlympusRawDevelopmentMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x2031 => 
                                pushDirectory(OlympusRawDevelopment2MakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x2040 => 
                                pushDirectory(OlympusImageProcessingMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x2050 => 
                                pushDirectory(OlympusFocusInfoMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x3000 => 
                                pushDirectory(OlympusRawInfoMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case 0x4000 =>  
                                pushDirectory(OlympusMakernoteDirectory())
                                TiffReader.processIfd(this, reader, processedIfdOffsets, tagOffset, tiffHeaderOffset)
                                return true
                            case _ => ()
                        }
                    }
                    if (v.getClassName() == "PanasonicRawIFD0Directory") {
                        match (tagId) {
                            case 0x0013 => 
                                var dirWbInfo = PanasonicRawWbInfoDirectory()
                                dirWbInfo.setParent(v)
                                _metadata.addDirectory(dirWbInfo)
                                processBinary(dirWbInfo, tagOffset, reader, byteCount, false, 2)
                                return true
                            case 0x0027 => 
                                var dirWbInfo2 = PanasonicRawWbInfo2Directory()
                                dirWbInfo2.setParent(v)
                                _metadata.addDirectory(dirWbInfo2)
                                processBinary(dirWbInfo2, tagOffset, reader, byteCount, false, 3)
                                return true
                            case 0x0119 => 
                                var dirDistort = PanasonicRawDistortionDirectory()
                                dirDistort.setParent(v)
                                _metadata.addDirectory(dirDistort)
                                processBinary(dirDistort, tagOffset, reader, byteCount, true, 1)
                                return true
                            case _ => ()
                        }
                    }
                    if (tagId == PanasonicRawIFD0Directory.TagJpgFromRaw && v.getClassName() == "PanasonicRawIFD0Directory") {
                        let jpegrawbytes = reader.getBytes(tagOffset, byteCount)
                        let jpegmem = ByteBuffer()
                        jpegmem.write(jpegrawbytes)
                        try {
                            let jpegDirectory = JpegMetadataReader.readMetadata(jpegmem)
                            for (directory in jpegDirectory.getDirectories()) {
                                directory.setParent(v)
                                _metadata.addDirectory(directory)
                            }
                            return true
                        } catch (e: JpegProcessingException) {
                            v.addError("Error processing JpgFromRaw: " + e.message)
                        } catch (e: IOException) {
                            v.addError("Error reading JpgFromRaw: " + e.message)
                        }
                    }
                    // if (tagId == SonyType1MakernoteDirectory.TAG_9050B && v.getClassName() == "SonyType1MakernoteDirectory") {
                    //     let bytes = reader.getBytes(tagOffset, byteCount)
                    //     let directory = SonyTag9050bDirectory.read(bytes)
                    //     directory.setParent(v)
                    //     _metadata.addDirectory(directory)
                    //     return true
                    // }
                    if (v.getClassName() == "NikonType2MakernoteDirectory") {
                        if (tagId == NikonType2MakernoteDirectory.TAG_PICTURE_CONTROL || tagId == NikonType2MakernoteDirectory.TAG_PICTURE_CONTROL_2) {
                            if (byteCount == 58) {
                                let bytes = reader.getBytes(tagOffset, byteCount)
                                let directory = NikonPictureControl1Directory.read(bytes)
                                directory.setParent(v)
                                _metadata.addDirectory(directory)
                                return true
                            } 
                            if (byteCount == 68) {
                                let bytes = reader.getBytes(tagOffset, byteCount)
                                let directory = NikonPictureControl2Directory.read(bytes)
                                directory.setParent(v)
                                _metadata.addDirectory(directory)
                                return true
                            }
                        }
                    }
                }
            }else{
                // XmpReader().extract(reader.getNullTerminatedBytes(tagOffset, byteCount), _metadata, v)
                return true
            }
            return false
        }
        return None
    }

    private static func processBinary(directory: Directory, tagValueOffset: Int32, reader: RandomAccessReader, byteCount: Int32, isSigned: Bool, arrayLength: Int32): Unit {
        let byteSize :Int32 = 2
        var i:Int32 = 0
        while (i <= byteCount) {
            if (directory.hasTagName(i)) {
                if (i < byteCount - 1 && directory.hasTagName(i + 1)) {
                    if (isSigned) {
                        directory.setObject(i, reader.getInt16(tagValueOffset + (i * byteSize)))
                    } else {
                        directory.setObject(i, reader.getUInt16(tagValueOffset + (i * byteSize)))
                    }
                } else {
                    if (isSigned) {
                        let val = Array<Int16>(Int64(arrayLength)) { _ => 0 }
                        for (j in 0..val.size) {
                            val[j] = reader.getInt16(tagValueOffset + ((i + Int32(j)) * byteSize))
                        }
                        directory.setObjectArray(i, val)
                    } else {
                        let val = Array<Int32>(Int64(arrayLength)) { _ => 0 }
                        for (j in 0..Int64(val.size)) {
                            val[j] = reader.getUInt16(tagValueOffset + ((i + Int32(j)) * byteSize))
                        }
                        directory.setObjectArray(i, val)
                    }
                    i = i + arrayLength - 1
                }
            }
        }
    }

    private static func getReaderString(reader: RandomAccessReader, makernoteOffset: Int32, bytesRequested: Int32): String {
        try {
            return reader.getString(makernoteOffset, bytesRequested, Charsets.UTF8)
        } catch (e: BufferBoundsException) {
            return ""
        }
    }

    private func processMakernote(makernoteOffset: Int32, processedIfdOffsets: Set<Int32>, tiffHeaderOffset: Int32, reader: RandomAccessReader): ?Bool {
        // println("processMakernote in")
        if (_currentDirectory.isNone()) {
            throw Exception("No current directory")
        }
        let ifd0Directory = this._metadata.getFirstDirectoryOfType("ExifIFD0Directory")
        var cameraMake: ?String = None
        // println("before cameraMake : ${cameraMake}")
        if (let Some(v) <- ifd0Directory ) {   
            cameraMake =  v.getString(ExifIFD0Directory.TAG_MAKE)
        }
        // println("after cameraMake : ${cameraMake}")
        let firstTwoChars = getReaderString(reader, makernoteOffset, 2)
        let firstThreeChars = getReaderString(reader, makernoteOffset, 3)
        let firstFourChars = getReaderString(reader, makernoteOffset, 4)
        let firstFiveChars = getReaderString(reader, makernoteOffset, 5)
        let firstSixChars = getReaderString(reader, makernoteOffset, 6)
        let firstSevenChars = getReaderString(reader, makernoteOffset, 7)
        let firstEightChars = getReaderString(reader, makernoteOffset, 8)
        let firstNineChars = getReaderString(reader, makernoteOffset, 9)
        let firstTenChars = getReaderString(reader, makernoteOffset, 10)
        let firstTwelveChars = getReaderString(reader, makernoteOffset, 12)
        let byteOrderBefore = reader.isMotorolaByteOrder()
        
        if ("OLYMP\u{0000}" == firstSixChars || "EPSON" ==  firstFiveChars || "AGFA" ==  firstFourChars) {
            // Olympus Makernote
            // Epson and Agfa use Olympus makernote standard: http://www.ozhiker.com/electronics/pjmt/jpeg_info/
            pushDirectory(OlympusMakernoteDirectory())
            TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, tiffHeaderOffset)
        } else {
            if ("OLYMPUS\u{0000}II" == firstTenChars) {
            // Olympus Makernote (alternate)
            // Note that data is relative to the beginning of the makernote
            // http://exiv2.org/makernote.html
            pushDirectory(OlympusMakernoteDirectory())
            TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 12, makernoteOffset)
            } else if (let Some(v) <- cameraMake && v.toAsciiUpper().startsWith("MINOLTA")) {
                // Cases seen with the model starting with MINOLTA in capitals seem to have a valid Olympus makernote
                // area that commences immediately.
                pushDirectory(OlympusMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
            } else if (let Some(v) <- cameraMake && v.trimAscii().toAsciiUpper().startsWith("NIKON")) {
                if ("Nikon" == firstFiveChars) {
                    /* There are two scenarios here:
                    * Type 1:                  **
                    * :0000: 4E 69 6B 6F 6E 00 01 00-05 00 02 00 02 00 06 00 Nikon...........
                    * :0010: 00 00 EC 02 00 00 03 00-03 00 01 00 00 00 06 00 ................
                    * Type 3:                  **
                    * :0000: 4E 69 6B 6F 6E 00 02 00-00 00 4D 4D 00 2A 00 00 Nikon....MM.*...
                    * :0010: 00 08 00 1E 00 01 00 07-00 00 00 04 30 32 30 30 ............0200
                    */
                    match (reader.getUInt8(makernoteOffset + 6)) {
                        case 1 =>
                            pushDirectory(NikonType1MakernoteDirectory())
                            TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, tiffHeaderOffset)
                        case 2 =>
                            println("NikonType2MakernoteDirectory")
                            pushDirectory(NikonType2MakernoteDirectory())
                            TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 18, makernoteOffset + 10)
                        case _ =>
                            if(let Some(v) <- _currentDirectory){
                                v.addError("Unsupported Nikon makernote data ignored.")
                            } 
                    }
                } else {
                    //The IFD begins with the first Makernote byte (no ASCII name).  This occurs with CoolPix 775, E990 and D1 models.
                    pushDirectory(NikonType2MakernoteDirectory())
                    TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
                }
            } else if ("SONY CAM" == firstEightChars || "SONY DSC" == firstEightChars) {
                pushDirectory(SonyType1MakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 12, tiffHeaderOffset)
            // Do this check LAST after most other Sony checks
            } else if (let Some(v) <- cameraMake && 
                        v.startsWith("SONY") &&
                        reader.getBytes(makernoteOffset, 2) != [0x01, 0x00]) {
                // The IFD begins with the first Makernote byte (no ASCII name). Used in SR2 and ARW images
                pushDirectory(SonyType1MakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
            } else if ("SEMC MS\u{0000}\u{0000}\u{0000}\u{0000}\u{0000}" == firstTwelveChars) {
                // force MM for this directory
                reader.setMotorolaByteOrder(true)
                // skip 12 byte header + 2 for "MM" + 6
                pushDirectory(SonyType6MakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 20, tiffHeaderOffset)
            } else if ("SIGMA\u{0000}\u{0000}\u{0000}" == firstEightChars || "FOVEON\u{0000}\u{0000}" == firstEightChars) {
                // pushDirectory(SigmaMakernoteDirectory())
                // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 10, tiffHeaderOffset)
            } else if ("KDK" == firstThreeChars) {
                reader.setMotorolaByteOrder(firstSevenChars == "KDK INFO")
                var directory:KodakMakernoteDirectory = KodakMakernoteDirectory()
                _metadata.addDirectory(directory)
                processKodakMakernote(directory, makernoteOffset, reader)
            } else if (let Some(v) <- cameraMake && "Canon" == v) {
                pushDirectory(CanonMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
            } else if (let Some(v) <- cameraMake && v.toAsciiUpper().startsWith("CASIO")) {
                if ("QVC\u{0000}\u{0000}\u{0000}" == firstSixChars) {
                    pushDirectory(CasioType2MakernoteDirectory())
                    TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 6, tiffHeaderOffset)
                } else {
                    pushDirectory(CasioType1MakernoteDirectory())
                    TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
                }
            } else if("FUJIFILM" == firstEightChars){
                // Note that this also applies to certain Leica cameras, such as the Digilux-4.3
                reader.setMotorolaByteOrder(false)
                // the 4 bytes after "FUJIFILM" in the makernote point to the start of the makernote
                // IFD, though the offset is relative to the start of the makernote, not the TIFF
                // header (like everywhere else)
                var ifdStart:Int32 = makernoteOffset + reader.getInt32(makernoteOffset + 8)
                pushDirectory(FujifilmMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, ifdStart, makernoteOffset)
            } else if(let Some(v) <- cameraMake && "Fujifilm" == v){
               // Note that this also applies to certain Leica cameras, such as the Digilux-4.3
                reader.setMotorolaByteOrder(false)
                // the 4 bytes after "FUJIFILM" in the makernote point to the start of the makernote
                // IFD, though the offset is relative to the start of the makernote, not the TIFF
                // header (like everywhere else)
                var ifdStart:Int32 = makernoteOffset + reader.getInt32(makernoteOffset + 8)
                pushDirectory(FujifilmMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, ifdStart, makernoteOffset)
            } else if ("KYOCERA" == firstSevenChars) {
                // http://www.ozhiker.com/electronics/pjmt/jpeg_info/kyocera_mn.html
                // pushDirectory(KyoceraMakernoteDirectory())
                // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 22, tiffHeaderOffset)
            } else if ("LEICA" == firstFiveChars) {
                reader.setMotorolaByteOrder(false)

                // used by the X1/X2/X VARIO/T
                // (X1 starts with "LEICA\0\x01\0", Make is "LEICA CAMERA AG")
                // (X2 starts with "LEICA\0\x05\0", Make is "LEICA CAMERA AG")
                // (X VARIO starts with "LEICA\0\x04\0", Make is "LEICA CAMERA AG")
                // (T (Typ 701) starts with "LEICA\0\0x6", Make is "LEICA CAMERA AG")
                // (X (Typ 113) starts with "LEICA\0\0x7", Make is "LEICA CAMERA AG")

                if ("LEICA\0\u{0001}\0" == firstEightChars ||
                    "LEICA\0\u{0004}\0" == firstEightChars ||
                    "LEICA\0\u{0005}\0" == firstEightChars ||
                    "LEICA\0\u{0006}\0" == firstEightChars ||
                    "LEICA\0\u{0007}\0" == firstEightChars){
                    // pushDirectory(LeicaType5MakernoteDirectory())
                    // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, makernoteOffset)
                } else if (let Some(v) <- cameraMake && "Leica Camera AG" == v) {
                    // pushDirectory(LeicaMakernoteDirectory())
                    // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, tiffHeaderOffset)
                } else if (let Some(v) <- cameraMake && "LEICA" == v) {
                    // Some Leica cameras use Panasonic makernote tags
                    // pushDirectory(PanasonicMakernoteDirectory())
                    // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, tiffHeaderOffset)
                } else {
                    return false
                }
            } else if ("Panasonic\u{0000}\u{0000}\u{0000}" == firstTwelveChars) {
                // NON-Standard TIFF IFD Data using Panasonic Tags. There is no Next-IFD pointer after the IFD
                // Offsets are relative to the start of the TIFF header at the beginning of the EXIF segment
                // more information here: http://www.ozhiker.com/electronics/pjmt/jpeg_info/panasonic_mn.html
                pushDirectory(PanasonicMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 12, tiffHeaderOffset)
            } else if ("AOC\u{0000}" == firstFourChars) {
                // NON-Standard TIFF IFD Data using Casio Type 2 Tags
                // IFD has no Next-IFD pointer at end of IFD, and
                // Offsets are relative to the start of the current IFD tag, not the TIFF header
                // Observed for:
                // - Pentax ist D
                pushDirectory(CasioType2MakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 6, makernoteOffset)
            } else if (let Some(v) <- cameraMake && (v.toAsciiUpper().startsWith("PENTAX") || v.toAsciiUpper().startsWith("ASAHI"))) {
                // NON-Standard TIFF IFD Data using Pentax Tags
                // IFD has no Next-IFD pointer at end of IFD, and
                // Offsets are relative to the start of the current IFD tag, not the TIFF header
                // Observed for:
                // - PENTAX Optio 330
                // - PENTAX Optio 430
                // pushDirectory(PentaxMakernoteDirectory())
                // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, makernoteOffset)
           } else if ("KC" == firstTwoChars || "MINOL" == firstFiveChars || "MLY" == firstThreeChars || "+M+M+M+M" == firstEightChars) {
               // This Konica data is not understood.  Header identified in accordance with information at this site:
               // http://www.ozhiker.com/electronics/pjmt/jpeg_info/minolta_mn.html
               // TODO add support for minolta/konica cameras
               //exifDirectory.addError("Unsupported Konica/Minolta data ignored.")
            } else if ("SANYO\0\\1\0" == firstEightChars) {
                // pushDirectory(SanyoMakernoteDirectory())
                // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, makernoteOffset)
            } else if (let Some(v) <- cameraMake && v.toAsciiLower().startsWith("ricoh")) {
                if (firstTwoChars == "Rv" || firstThreeChars == "Rev") {
                    // This is a textual format, where the makernote bytes look like:
                    //   Rv0103Rg1CBg18Ll0Ld0Aj0000Bn0473800Fp2E00:
                    //   Rv0103Rg1CBg18Ll0Ld0Aj0000Bn0473800Fp2D05:
                    //   Rv0207Sf6C84Rg76Bg60Gg42Ll0Ld0Aj0004Bn0B02900Fp10B8Md6700Ln116900086D27Sv263:0000000000000000000000
                    // This format is currently unsupported
                    return false
                } else if (firstFiveChars == "Ricoh") {
                    // Always in Motorola byte order
                    // reader.setMotorolaByteOrder(true)
                    // pushDirectory(RicohMakernoteDirectory())
                    // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 8, makernoteOffset)
                }
            } else if (firstTenChars == "Apple iOS\0") {
                // Always in Motorola byte order
                let orderBefore:Bool = reader.isMotorolaByteOrder()
                reader.setMotorolaByteOrder(true)
                pushDirectory(AppleMakernoteDirectory())
                TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset + 14, makernoteOffset)
                reader.setMotorolaByteOrder(orderBefore)
            } else if (reader.getUInt16(makernoteOffset) == 0xF101) {
                // var directory:ReconyxHyperFireMakernoteDirectory = ReconyxHyperFireMakernoteDirectory()
                // _metadata.addDirectory(directory)
                // processReconyxHyperFireMakernote(directory, makernoteOffset, reader)
            } else if (firstNineChars == "RECONYXUF") {
                // var directory:ReconyxUltraFireMakernoteDirectory = ReconyxUltraFireMakernoteDirectory()
                // _metadata.addDirectory(directory)
                // processReconyxUltraFireMakernote(directory, makernoteOffset, reader)
            } else if (firstNineChars == "RECONYXH2") {
                // var directory:ReconyxHyperFire2MakernoteDirectory = ReconyxHyperFire2MakernoteDirectory()
                // _metadata.addDirectory(directory)
                // processReconyxHyperFire2Makernote(directory, makernoteOffset, reader)
            } else if (let Some(v) <- cameraMake && "SAMSUNG" == v) {
                // Only handles Type2 notes correctly. Others aren't implemented, and it's complex to determine which ones to use
                // pushDirectory(SamsungType2MakernoteDirectory())
                // TiffReader.processIfd(this, reader, processedIfdOffsets, makernoteOffset, tiffHeaderOffset)
            } else {
                // The makernote is not comprehended by this library.
                // If you are reading this and believe a particular camera's image should be processed, get in touch.
                return false
            }
        }
        reader.setMotorolaByteOrder(byteOrderBefore)
        return true
    }

    private static func handlePrintIM(directory: Directory, tagId: Int32): Bool {
        if (tagId == ExifDirectoryBase.TAG_PRINT_IMAGE_MATCHING_INFO) {
            return true
        }
        if (tagId == 0x0E00) {
            if (directory.getClassName() == "CasioType2MakernoteDirectory" ||
                directory.getClassName() == "KyoceraMakernoteDirectory" ||
                directory.getClassName() == "NikonType2MakernoteDirectory" ||
                directory.getClassName() == "OlympusMakernoteDirectory" ||
                directory.getClassName() == "PanasonicMakernoteDirectory" ||
                directory.getClassName() == "PentaxMakernoteDirectory" ||
                directory.getClassName() == "RicohMakernoteDirectory" ||
                directory.getClassName() == "SanyoMakernoteDirectory" ||
                directory.getClassName() == "SonyType1MakernoteDirectory") {
                return true
            }
        }
        return false
    }

    // private static func processPrintIM(directory: PrintIMDirectory, tagValueOffset: Int32, reader: RandomAccessReader, byteCount: Int32): Unit {
    //     var resetByteOrder: ?Bool = None
    //     if (byteCount == 0) {
    //         directory.addError("Empty PrintIM data")
    //         return
    //     }
    //     if (byteCount <= 15) {
    //         directory.addError("Bad PrintIM data")
    //         return
    //     }
    //     let header = reader.getString(tagValueOffset, 12, Charsets.UTF8)
    //     if (!header.startsWith("PrintIM")) {
    //         directory.addError("Invalid PrintIM header")
    //         return
    //     }
    //     var num = reader.getUInt16(tagValueOffset + 14)
    //     if (byteCount < 16 + num * 6) {
    //         resetByteOrder = reader.isMotorolaByteOrder()
    //         reader.setMotorolaByteOrder(!reader.isMotorolaByteOrder())
    //         num = reader.getUInt16(tagValueOffset + 14)
    //         if (byteCount < 16 + num * 6) {
    //             directory.addError("Bad PrintIM size")
    //             return
    //         }
    //     }
    //     if (Int64(header.size) >= 12) {
    //         directory.setObject(PrintIMDirectory.TagPrintImVersion, header[8..12])
    //     }
    //     for (n in 0..num) {
    //         let pos = tagValueOffset + 16 + n * 6
    //         let tag = reader.getUInt16(pos)
    //         let val = reader.getUInt32(pos + 2)
    //         directory.setObject(tag, val)
    //     }
    //     if (let Some(v) <- resetByteOrder) {
    //         reader.setMotorolaByteOrder(v)
    //     }
    // }

    private static func processKodakMakernote(directory: KodakMakernoteDirectory, tagValueOffset: Int32, reader: RandomAccessReader): Unit {
        let dataOffset = tagValueOffset + 8
        try {
            directory.setStringValue(KodakMakernoteDirectory.TAG_KODAK_MODEL, reader.getStringValue(dataOffset, 8, Charsets.UTF8))
            directory.setInt(KodakMakernoteDirectory.TAG_QUALITY, Int32(reader.getUInt8(dataOffset + 9)))
            directory.setInt(KodakMakernoteDirectory.TAG_BURST_MODE, Int32(reader.getUInt8(dataOffset + 10)))
            directory.setInt(KodakMakernoteDirectory.TAG_IMAGE_WIDTH, reader.getUInt16(dataOffset + 12))
            directory.setInt(KodakMakernoteDirectory.TAG_IMAGE_HEIGHT, reader.getUInt16(dataOffset + 14))
            directory.setInt(KodakMakernoteDirectory.TAG_YEAR_CREATED, reader.getUInt16(dataOffset + 16))
            directory.setByteArray(KodakMakernoteDirectory.TAG_MONTH_DAY_CREATED, reader.getBytes(Int32(dataOffset + 18), 2))
            directory.setByteArray(KodakMakernoteDirectory.TAG_TIME_CREATED, reader.getBytes(Int32(dataOffset + 20), 4))
            directory.setInt(KodakMakernoteDirectory.TAG_BURST_MODE_2, Int32(reader.getUInt16(dataOffset + 24)))
            directory.setInt(KodakMakernoteDirectory.TAG_SHUTTER_MODE, Int32(reader.getUInt8(dataOffset + 27)))
            directory.setInt(KodakMakernoteDirectory.TAG_METERING_MODE, Int32(reader.getUInt8(dataOffset + 28)))
            directory.setInt(KodakMakernoteDirectory.TAG_SEQUENCE_NUMBER, Int32(reader.getUInt8(dataOffset + 29)))
            directory.setInt(KodakMakernoteDirectory.TAG_F_NUMBER, reader.getUInt16(dataOffset + 30))
            directory.setLong(KodakMakernoteDirectory.TAG_EXPOSURE_TIME, reader.getInt64(dataOffset + 32))
            directory.setInt(KodakMakernoteDirectory.TAG_EXPOSURE_COMPENSATION, Int32(reader.getInt16(dataOffset + 36)))
            directory.setInt(KodakMakernoteDirectory.TAG_FOCUS_MODE, Int32(reader.getUInt8(dataOffset + 56)))
            directory.setInt(KodakMakernoteDirectory.TAG_WHITE_BALANCE, Int32(reader.getUInt8(dataOffset + 64)))
            directory.setInt(KodakMakernoteDirectory.TAG_FLASH_MODE, Int32(reader.getUInt8(dataOffset + 92)))
            directory.setInt(KodakMakernoteDirectory.TAG_FLASH_FIRED, Int32(reader.getUInt8(dataOffset + 93)))
            directory.setInt(KodakMakernoteDirectory.TAG_ISO_SETTING, reader.getUInt16(dataOffset + 94))
            directory.setInt(KodakMakernoteDirectory.TAG_ISO, reader.getUInt16(dataOffset + 96))
            directory.setInt(KodakMakernoteDirectory.TAG_TOTAL_ZOOM, reader.getUInt16(dataOffset + 98))
            directory.setInt(KodakMakernoteDirectory.TAG_DATE_TIME_STAMP, reader.getUInt16(dataOffset + 100))
            directory.setInt(KodakMakernoteDirectory.TAG_COLOR_MODE, reader.getUInt16(dataOffset + 102))
            directory.setInt(KodakMakernoteDirectory.TAG_DIGITAL_ZOOM, reader.getUInt16(dataOffset + 104))
            directory.setInt(KodakMakernoteDirectory.TAG_SHARPNESS, Int32(reader.getInt8(dataOffset + 107)))
        } catch (ex: IOException) {
            directory.addError("Error processing Kodak makernote data: " + ex.message)
        }
    }

    // private static func processReconyxHyperFireMakernote(directory: ReconyxHyperFireMakernoteDirectory, makernoteOffset: Int32, reader: RandomAccessReader): Unit {
    //     directory.setObject(ReconyxHyperFireMakernoteDirectory.TAG_MAKERNOTE_VERSION, reader.getUInt16(makernoteOffset))
    //     let major :Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION)
    //     let minor :Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION + 2)
    //     let revision :Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION + 4)
    //     let buildYear :String = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION + 6)
    //     let buildDate :String = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION + 8)
    //     let buildYearAndDate: String = (buildYear) + (buildDate)
    //     var build: ?Int32 = None
    //     try {
    //         build = Int32.parse(buildYearAndDate)
    //     } catch (e: IllegalArgumentException) {
    //         build = 0
    //     }
    //     if (let Some(v) <- build) {
    //         directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION, "${major}.${minor}.${revision}.${build}")
    //     } else {
    //         directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION,"${major}.${minor}.${revision}")
    //         directory.addError("Error processing Reconyx HyperFire makernote data: build \'" + (buildYearAndDate) + "\' is not in the expected format and will be omitted from Firmware Version.")
    //     }
    //     directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_TRIGGER_MODE, "" + Rune(reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_TRIGGER_MODE)).toString())
    //     directory.setIntArray(ReconyxHyperFireMakernoteDirectory.TAG_SEQUENCE, [Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_SEQUENCE)), Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_SEQUENCE + 2))])
    //     let eventNumberHigh :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_EVENT_NUMBER)
    //     let eventNumberLow :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_EVENT_NUMBER + 2)
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_EVENT_NUMBER, (eventNumberHigh << 16) + eventNumberLow)
    //     let seconds :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL)
    //     let minutes :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 2)
    //     let hour :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 4)
    //     let month :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 6)
    //     let day :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 8)
    //     let year :Int32  = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 10)
    //     if ((seconds >= 0 && seconds < 60) && (minutes >= 0 && minutes < 60) && (hour >= 0 && hour < 24) && (month >= 1 && month < 13) && (day >= 1 && day < 32) && (year >= 1 && year <= 9999)) {
    //         directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL,"${year}:${month}:${day} ${hour}:${minutes}:${seconds}")
    //     } else {
    //         directory.addError("Error processing Reconyx HyperFire makernote data: Date/Time Original " + year.toString() + "-" + month.toString() + "-" + day.toString() + " " + hour.toString() + ":" + minutes.toString() + ":" + seconds.toString() + " is not a valid date/time.")
    //     }
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_MOON_PHASE, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_MOON_PHASE))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_AMBIENT_TEMPERATURE_FAHRENHEIT, reader.getInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_AMBIENT_TEMPERATURE_FAHRENHEIT))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_AMBIENT_TEMPERATURE, reader.getInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_AMBIENT_TEMPERATURE))
    //     directory.setStringValue(ReconyxHyperFireMakernoteDirectory.TAG_SERIAL_NUMBER, StringValue(reader.getBytes(makernoteOffset + Int64(ReconyxHyperFireMakernoteDirectory.TAG_SERIAL_NUMBER), 28), Charsets.UTF_16LE))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_CONTRAST, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_CONTRAST))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_BRIGHTNESS, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_BRIGHTNESS))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_SHARPNESS, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_SHARPNESS))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_SATURATION, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_SATURATION))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_INFRARED_ILLUMINATOR, reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_INFRARED_ILLUMINATOR))
    //     directory.setInt(ReconyxHyperFireMakernoteDirectory.TAG_MOTION_SENSITIVITY, Int64(reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_MOTION_SENSITIVITY)))
    //     directory.setDouble(ReconyxHyperFireMakernoteDirectory.TAG_BATTERY_VOLTAGE, Float64(reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_BATTERY_VOLTAGE)) / 1000.0)
    //     directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_USER_LABEL, reader.getNullTerminatedString(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_USER_LABEL, 44, Charsets.UTF_8))
    // }

    // private static func processReconyxHyperFire2Makernote(directory: ReconyxHyperFire2MakernoteDirectory, makernoteOffset: Int32, reader: RandomAccessReader): Unit {
    //     let major:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION)
    //     let minor:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION + 2)
    //     let revision:String = reader.getUInt16(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_FIRMWARE_VERSION + 4)
    //     let buildYear:String = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION + 6)
    //     let buildDate:String = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION + 8)
    //     let buildYearAndDate: String = (buildYear) + (buildDate)
    //     var buildOp: ?Int32 = None
    //     try {
    //         buildOp = Int32.parse(buildYearAndDate)
    //     } catch (e: TimeParseException) {
    //         buildOp = None
    //     }
    //     if (let Some(build) <- buildOp) {
    //         directory.setString(ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION, "${major}.${minor}.${revision}.${build}")
    //     } else {
    //         directory.setString(ReconyxHyperFire2MakernoteDirectory.TAG_FIRMWARE_VERSION,  "${major}.${minor}.${revision}")
    //         directory.addError("Error processing Reconyx HyperFire 2 makernote data: build \'" + (buildYearAndDate) + "\' is not in the expected format and will be omitted from Firmware Version.")
    //     }
    //     directory.setIntArray(ReconyxHyperFire2MakernoteDirectory.TAG_SEQUENCE, [Int64(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_SEQUENCE)), Int64(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_SEQUENCE + 2))])
    //     let eventNumberHigh:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_EVENT_NUMBER)
    //     let eventNumberLow:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_EVENT_NUMBER + 2)
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_EVENT_NUMBER, (shl(eventNumberHigh, 16)) + eventNumberLow)
    //     let seconds:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL)
    //     let minutes:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 2)
    //     let hour:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 4)
    //     let month:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 6)
    //     let day:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 8)
    //     let year:Int32 = reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 10)
    //     if ((seconds >= 0 && seconds < 60) && (minutes >= 0 && minutes < 60) && (hour >= 0 && hour < 24) && (month >= 1 && month < 13) && (day >= 1 && day < 32) && (year >= 1 && year <= 9999)) {
    //         directory.setString(ReconyxHyperFire2MakernoteDirectory.TAG_DATE_TIME_ORIGINAL, "${year}/${month}/${day} ${hour}:${minutes}:${seconds}")
    //     } else {
    //         directory.addError("Error processing Reconyx HyperFire 2 makernote data: Date/Time Original " + year.toString() + "-" + month.toString() + "-" + day.toString() + " " + hour.toString() + ":" + minutes.toString() + ":" + seconds.toString() + " is not a valid date/time.")
    //     }
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_MOON_PHASE, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_MOON_PHASE)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_TEMPERATURE_FAHRENHEIT, Int32(reader.getInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_TEMPERATURE_FAHRENHEIT)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_TEMPERATURE, Int32(reader.getInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_TEMPERATURE)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_CONTRAST, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_CONTRAST)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_BRIGHTNESS, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_BRIGHTNESS)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_SHARPNESS, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_SHARPNESS)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_SATURATION, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_SATURATION)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_FLASH, Int32(reader.getByte(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_FLASH)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_INFRARED, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_INFRARED)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_LIGHT, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_AMBIENT_LIGHT)))
    //     directory.setInt(ReconyxHyperFire2MakernoteDirectory.TAG_MOTION_SENSITIVITY, Int32(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_MOTION_SENSITIVITY)))
    //     directory.setDouble(ReconyxHyperFire2MakernoteDirectory.TAG_BATTERY_VOLTAGE, Float64(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_BATTERY_VOLTAGE)) / 1000.0)
    //     directory.setDouble(ReconyxHyperFire2MakernoteDirectory.TAG_BATTERY_VOLTAGE_AVG, Float64(reader.getUInt16(makernoteOffset + ReconyxHyperFire2MakernoteDirectory.TAG_BATTERY_VOLTAGE_AVG)) / 1000.0)
    //     directory.setString(ReconyxHyperFireMakernoteDirectory.TAG_USER_LABEL, reader.getNullTerminatedString(makernoteOffset + ReconyxHyperFireMakernoteDirectory.TAG_USER_LABEL, 44, Charsets.UTF_8))
    //     directory.setStringValue(ReconyxHyperFire2MakernoteDirectory.TAG_SERIAL_NUMBER, StringValue(reader.getBytes(makernoteOffset + Int64(ReconyxHyperFire2MakernoteDirectory.TAG_SERIAL_NUMBER), 28), Charsets.UTF_16LE))
    // }

    // private static func processReconyxUltraFireMakernote(directory: ReconyxUltraFireMakernoteDirectory, makernoteOffset: Int32, reader: RandomAccessReader): Unit {
    //     directory.setString(ReconyxUltraFireMakernoteDirectory.TAG_LABEL, reader.getString(makernoteOffset, 9, Charsets.UTF_8))
    //     directory.setInt(ReconyxUltraFireMakernoteDirectory.TAG_SEQUENCE, [Int64(reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_SEQUENCE)), Int64(reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_SEQUENCE + 1))])
    //     let seconds = reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL)
    //     let minutes = reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 1)
    //     let hour = reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 2)
    //     let day = reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 3)
    //     let month = reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_DATE_TIME_ORIGINAL + 4)
    //     directory.setInt(ReconyxUltraFireMakernoteDirectory.TAG_MOON_PHASE, Int32(reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_MOON_PHASE)))
    //     directory.setInt(ReconyxUltraFireMakernoteDirectory.TAG_FLASH, Int32(reader.getByte(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_FLASH)))
    //     directory.setStringValue(ReconyxUltraFireMakernoteDirectory.TAG_SERIAL_NUMBER, StringValue(reader.getBytes(makernoteOffset + Int64(ReconyxUltraFireMakernoteDirectory.TAG_SERIAL_NUMBER), 14), Charsets.UTF_8))
    //     directory.setString(ReconyxUltraFireMakernoteDirectory.TAG_USER_LABEL, reader.getNullTerminatedString(makernoteOffset + ReconyxUltraFireMakernoteDirectory.TAG_USER_LABEL, 20, Charsets.UTF_8))
    // }
}