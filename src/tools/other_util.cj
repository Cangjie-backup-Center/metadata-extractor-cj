/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.tools
import std.math.*
import std.collection.*
import std.time.*
import std.convert.*
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import metadata_extractor4cj.metadata.exception.MetadataException

public class OtherUtil{

    public static func decimalFormat(num:Float64,format:String):String{
        var cArray = ArrayList<Int64>()
        var str = StringBuilder()
        var multiple = 1.0
        match(format){
            case "0.0" => multiple = 10.0
            case "0.#" => multiple = 10.0
            case "0.##" => multiple = 100.0
            case "0.###" => multiple = 1000.0
            case "0.####" => multiple = 10000.0
            case _ => multiple = 1.0
        }
        var interger:Int64 = Int64(round(num))
        if(interger > Int64(num)){
            interger = interger-1
        }
        str.append(interger)
        var b = (Int64(round(num*multiple))-interger*Int64(multiple))
        if(b == 0){
            return str.toString()
        }
        str.append(".")
        while(b != 0){
            cArray.add(b%10)
            b = b/10
        }
        cArray.reverse()

        var arraySize = cArray.size
        var formatlength = format.size
        while(arraySize < (formatlength-2)){
             str.append(0)
             formatlength--
        }

        for(i in 0..cArray.size){
            str.append(cArray.get(i).getOrThrow())
        }
        return str.toString()
    }

    public static func decimalFormatMath(num:Float64,format:String):String{
        match(format){
            case "0.0" => return num.format(".1")
            case "0.#" => return num.format(".1")
            case "0.##" => return num.format(".2")
            case "0.###" => return num.format(".3")
            case "0.####" => return num.format(".4")
            case _ =>  return "${num}"
        }
    }

    public static func decimalPlacesToReservedDigits(decimalPlaces: Int32):String{
        match(decimalPlaces){
            case 1 => return "0.#"
            case 2 => return "0.##" 
            case 3 => return "0.###"
            case 4 => return "0.####"
            case _ =>  return "${decimalPlaces}"
        }
    }

    public static func formatDateTimeToChinese(dateTimeInput:DateTime):String{
        var str = StringBuilder() 
        var dateTime =dateTimeInput.inTimeZone(TimeZone.Local)

        var dayOfWeek = dateTime.dayOfWeek.toString()
        var strDayOfWeek = ""
        match (dayOfWeek) {
            case "Monday" => strDayOfWeek = "星期一"
            case "Tuesday" => strDayOfWeek = "星期二"
            case "Wednesday" => strDayOfWeek = "星期三"
            case "Thursday" => strDayOfWeek = "星期四"
            case "Friday" => strDayOfWeek = "星期五"
            case "Saturday" =>  strDayOfWeek = "星期六"
            case "Sunday" => strDayOfWeek = "星期天"
            case _ => strDayOfWeek = "错误"
        }
        var month = dateTime.monthValue.toString()
        var strMonth = ""
        match (month) {
            case "1" => strMonth = "一月"
            case "2" => strMonth = "二月"
            case "3" => strMonth = "三月"
            case "4" => strMonth = "四月"
            case "5" => strMonth = "五月"
            case "6" => strMonth = "六月"
            case "7" => strMonth = "七月"
            case "8" => strMonth = "八月"
            case "9" => strMonth = "九月"
            case "10" => strMonth = "十月"
            case "11" => strMonth = "十一月"
            case "12" => strMonth = "十二月"
            case _ => strMonth = "错误"
        }
        var otherTimeInfo = dateTime.format("dd HH:mm:ss +08:00 yyyy").toString()
        str.append(strDayOfWeek)
        str.append(" ")
        str.append(strMonth)
        str.append(" ")
        str.append(otherTimeInfo)
        return str.toString()
    }

    public static func formatDateTimeToEn(dateTimeInput:DateTime):String{
        var str = StringBuilder() 
        var dateTime =dateTimeInput.inTimeZone(TimeZone.Local)

        var dayOfWeek = dateTime.dayOfWeek.toString()
        var strDayOfWeek = ""
        match (dayOfWeek) {
            case "Monday" => strDayOfWeek = "Mon"
            case "Tuesday" => strDayOfWeek = "Tue"
            case "Wednesday" => strDayOfWeek = "Wed"
            case "Thursday" => strDayOfWeek = "Thu"
            case "Friday" => strDayOfWeek = "Fri"
            case "Saturday" =>  strDayOfWeek = "Sat"
            case "Sunday" => strDayOfWeek = "Sun"
            case _ => strDayOfWeek = "Error"
        }
        var month = dateTime.monthValue.toString()
        var strMonth = ""
        match (month) {
            case "1" => strMonth = "Jan"
            case "2" => strMonth = "Feb"
            case "3" => strMonth = "Mar"
            case "4" => strMonth = "Apr"
            case "5" => strMonth = "May"
            case "6" => strMonth = "Jun"
            case "7" => strMonth = "Jul"
            case "8" => strMonth = "Aug"
            case "9" => strMonth = "Sep"
            case "10" => strMonth = "Oct"
            case "11" => strMonth = "Nov"
            case "12" => strMonth = "Dec"
            case _ => strMonth = "Error"
        }
        var otherTimeInfo = dateTime.format("dd HH:mm:ss z yyyy").toString()
        str.append(strDayOfWeek)
        str.append(" ")
        str.append(strMonth)
        str.append(" ")
        str.append(otherTimeInfo)
        return str.toString().replace("UTC+08:00", "CST")
    }

    public static func bytes2StringByChartSet(bytes:Array<UInt8>,charset: Charset):String{
        var decoder = charset.newDecoder()
        return decoder.decode(bytes)
    }
    
    public static func timeTo24Hour(time:Int64):String{
        if(time < 10){
            return "0${time}"
        }
        return "${time}"
    }

    public static func formatFloat64Accuracy(scc: String,digits: Int64): String {
        if(let Some(v) <- scc.indexOf(".")){
            let str = scc[0..v]
            if (str.size >= 2) {
                return scc
            } else {
                return "0${str}"
            }
        }
        var src= ""
        for (i in 0..digits) {
            src += "0"
        }
        return "${scc}.${src}"
    }

    public static func decimalFormatInt32(scc: Int32,digits: Int64): String {
        var value = "${scc}"
        if (value.size >= digits) {
            return "${value}"
        } else {
            var datas = StringBuilder()
            for (_ in 0..(digits - value.size)){
                datas.append("0")
            }
            datas.append("${value}")
            return datas.toString()
        }
    }

    public static func hexadecimalFormat(value: Int32, digits: Int64): String {
        if (digits <= 0) {
            throw IllegalArgumentException("digits must be greater than 0.")
        }
        let tmps = value.format("#X")
        if (tmps.size-2 >= digits) {
            return tmps
        } else {
            let tmpslength = digits + 2
            let tmpsdatas = tmps.toArray()
            var src = Array<Byte>(tmpslength ,repeat:0)
            let lengths = tmpslength - tmps.size
            src[0] = tmpsdatas[0]
            src[1] = tmpsdatas[1]
            for (i in 2..(lengths + 2)) {
                src[i] = b'0'
            }
            for (i in (lengths + 2)..tmpslength) {
                src[i] = tmpsdatas[i-lengths]
            }
            var datss = unsafe {String.fromUtf8Unchecked(src)}
            return datss
        }
    }

    public static func addFilterElements(_filters:HashMap<Int32, String>):Unit{
        _filters.add(0, "Off")
        _filters.add(1, "Soft Focus")
        _filters.add(2, "Pop Art")
        _filters.add(3, "Pale & Light Color")
        _filters.add(4, "Light Tone")
        _filters.add(5, "Pin Hole")
        _filters.add(6, "Grainy Film")
        _filters.add(9, "Diorama")
        _filters.add(10, "Cross Process")
        _filters.add(12, "Fish Eye")
        _filters.add(13, "Drawing")
        _filters.add(14, "Gentle Sepia")
        _filters.add(15, "Pale & Light Color II")
        _filters.add(16, "Pop Art II")
        _filters.add(17, "Pin Hole II")
        _filters.add(18, "Pin Hole III")
        _filters.add(19, "Grainy Film II")
        _filters.add(20, "Dramatic Tone")
        _filters.add(21, "Punk")
        _filters.add(22, "Soft Focus 2")
        _filters.add(23, "Sparkle")
        _filters.add(24, "Watercolor")
        _filters.add(25, "Key Line")
        _filters.add(26, "Key Line II")
        _filters.add(27, "Miniature")
        _filters.add(28, "Reflection")
        _filters.add(29, "Fragmented")
        _filters.add(31, "Cross Process II")
        _filters.add(32, "Dramatic Tone II")
        _filters.add(33, "Watercolor I")
        _filters.add(34, "Watercolor II")
        _filters.add(35, "Diorama II")
        _filters.add(36, "Vintage")
        _filters.add(37, "Vintage II")
        _filters.add(38, "Vintage III")
        _filters.add(39, "Partial Color")
        _filters.add(40, "Partial Color II")
        _filters.add(41, "Partial Color III")
    }

    public static func arrayLengthGT16(length : Int64):Bool{
        return length > 16
    }

    public static func decimalToDegrees(input:Float64):String{
        if(input == 0.0){
            return "0"
        }
        return decimalFormatMath(input,"0.##").trimEnd("0").trimEnd(".")
    }

    public static func initMajorBrandAndVideoAndSoundAndVendorIdMap(_majorBrands: HashMap<String, String>,_videoCompressionTypes: HashMap<String, String>,_soundAudioFormats: HashMap<String, String>,_vendorIds: HashMap<String, String>):Unit{ 
        _videoCompressionTypes.add("3IVX", "3ivx MPEG-4")
        _videoCompressionTypes.add("3IV1", "3ivx MPEG-4 v1")
        _videoCompressionTypes.add("3IV2", "3ivx MPEG-4 v2")
        _videoCompressionTypes.add("avr ", "AVR-JPEG")
        _videoCompressionTypes.add("base", "Base")
        _videoCompressionTypes.add("WRLE", "BMP")
        _videoCompressionTypes.add("cvid", "Cinepak")
        _videoCompressionTypes.add("clou", "Cloud")
        _videoCompressionTypes.add("cmyk", "CMYK")
        _videoCompressionTypes.add("yuv2", "ComponentVideo")
        _videoCompressionTypes.add("yuvu", "ComponentVideoSigned")
        _videoCompressionTypes.add("yuvs", "ComponentVideoUnsigned")
        _videoCompressionTypes.add("dvc ", "DVC-NTSC")
        _videoCompressionTypes.add("dvcp", "DVC-PAL")
        _videoCompressionTypes.add("dvpn", "DVCPro-NTSC")
        _videoCompressionTypes.add("dvpp", "DVCPro-PAL")
        _videoCompressionTypes.add("fire", "Fire")
        _videoCompressionTypes.add("flic", "FLC")
        _videoCompressionTypes.add("b48r", "48RGB")
        _videoCompressionTypes.add("gif ", "GIF")
        _videoCompressionTypes.add("smc ", "Graphics")
        _videoCompressionTypes.add("h261", "Apple H261")
        _videoCompressionTypes.add("h263", "Apple VC H.263")
        _videoCompressionTypes.add("IV41", "Indeo4")
        _videoCompressionTypes.add("jpeg", "JPEG")
        _videoCompressionTypes.add("PNTG", "MacPaint")
        _videoCompressionTypes.add("msvc", "Microsoft Video1")
        _videoCompressionTypes.add("mjpa", "Apple Motion JPEG-A")
        _videoCompressionTypes.add("mjpb", "Apple Motion JPEG-B")
        _videoCompressionTypes.add("myuv", "MPEG YUV420")
        _videoCompressionTypes.add("dmb1", "OpenDML JPEG")
        _videoCompressionTypes.add("kpcd", "PhotoCD")
        _videoCompressionTypes.add("8BPS", "Planar RGB")
        _videoCompressionTypes.add("png ", "PNG")
        _videoCompressionTypes.add("qdrw", "QuickDraw")
        _videoCompressionTypes.add("qdgx", "QuickDrawGX")
        _videoCompressionTypes.add("raw ", "RAW")
        _videoCompressionTypes.add(".SGI", "SGI")
        _videoCompressionTypes.add("b16g", "16Gray")
        _videoCompressionTypes.add("b64a", "64ARGB")
        _videoCompressionTypes.add("SVQ1", "Sorenson Video 1")
        _videoCompressionTypes.add("SVQ3", "Sorenson Video 3")
        _videoCompressionTypes.add("syv9", "Sorenson YUV9")
        _videoCompressionTypes.add("tga ", "Targa")
        _videoCompressionTypes.add("b32a", "32AlphaGray")
        _videoCompressionTypes.add("tiff", "TIFF")
        _videoCompressionTypes.add("path", "Vector")
        _videoCompressionTypes.add("rpza", "Video (Road Pizza)")
        _videoCompressionTypes.add("ripl", "WaterRipple")
        _videoCompressionTypes.add("WRAW", "Windows RAW")
        _videoCompressionTypes.add("y420", "YUV420")
        _videoCompressionTypes.add("avc1", "H.264")
        _videoCompressionTypes.add("mp4v", "MPEG-4")
        _videoCompressionTypes.add("MP4V", "MPEG-4")
        _videoCompressionTypes.add("dvhp", "DVCPRO HD 720p60")
        _videoCompressionTypes.add("hdv2", "HDV 1080i60")
        _videoCompressionTypes.add("dvc+", "DV/DVCPRO - NTSC")
        _videoCompressionTypes.add("mx5p", "MPEG2 IMX 635/50 50mb/s")
        _videoCompressionTypes.add("mx3n", "MPEG2 IMX 635/50 30mb/s")
        _videoCompressionTypes.add("dv5p", "DVCPRO50")
        _videoCompressionTypes.add("hdv3", "HDV Final Cut Pro")
        _videoCompressionTypes.add("rle ", "Animation")
        _videoCompressionTypes.add("2vuY", "Uncompressed Y\'CbCr, 8-bit-per-component 4:2:2")
        _videoCompressionTypes.add("v308", "Uncompressed Y\'CbCr, 8-bit-per-component 4:4:4")
        _videoCompressionTypes.add("v408", "Uncompressed Y\'CbCr, 8-bit-per-component 4:4:4:4")
        _videoCompressionTypes.add("v216", "Uncompressed Y\'CbCr, 10, 12, 14, or 16-bit-per-component 4:2:2")
        _videoCompressionTypes.add("v410", "Uncompressed Y\'CbCr, 10-bit-per-component 4:4:4")
        _videoCompressionTypes.add("v210", "Uncompressed Y\'CbCr, 10-bit-per-component 4:2:2")
        _soundAudioFormats.add("NONE", "")
        _soundAudioFormats.add("raw ", "Uncompressed in offset-binary format")
        _soundAudioFormats.add("twos", "Uncompressed in two\'s-complement format")
        _soundAudioFormats.add("sowt", "16-bit little-endian, twos-complement")
        _soundAudioFormats.add("MAC3", "MACE 3:1")
        _soundAudioFormats.add("MAC6", "MACE 6:1")
        _soundAudioFormats.add("ima4", "IMA 4:1")
        _soundAudioFormats.add("fl32", "32-bit floating point")
        _soundAudioFormats.add("fl64", "64-bit floating point")
        _soundAudioFormats.add("in24", "24-bit integer")
        _soundAudioFormats.add("in32", "32-bit integer")
        _soundAudioFormats.add("ulaw", "uLaw 2:1")
        _soundAudioFormats.add("alaw", "uLaw 2:1")
        _soundAudioFormats.add(String.fromUtf8([0x6D, 0x73, 0x00, 0x02]), "Microsoft ADPCM-ACM code 2")
        _soundAudioFormats.add(String.fromUtf8([0x6D, 0x73, 0x00, 0x11]), "DVI/Intel IMAADPCM-ACM code 17")
        _soundAudioFormats.add("dvca", "DV Audio")
        _soundAudioFormats.add("QDMC", "QDesign music")
        _soundAudioFormats.add("QDM2", "QDesign music version 2")
        _soundAudioFormats.add("Qclp", "QUALCOMM PureVoice")
        _soundAudioFormats.add(String.fromUtf8([0x6D, 0x73, 0x00, 0x55]), "MPEG-1 layer 3, CBR only (pre-QT4.1)")
        _soundAudioFormats.add(".mp3", "MPEG-1 layer 3, CBR & VBR (QT4.1 and later)")
        _soundAudioFormats.add("mp4a", "MPEG-4, Advanced Audio Coding (AAC)")
        _soundAudioFormats.add("ac-3", "Digital Audio Compression Standard (AC-3, Enhanced AC-3)")
        _soundAudioFormats.add("aac ", "ISO/IEC 144963-3 AAC")
        _soundAudioFormats.add("agsm", "Apple GSM 10:1")
        _soundAudioFormats.add("alac", "Apple Lossless Audio Codec")
        _soundAudioFormats.add("conv", "Sample Format")
        _soundAudioFormats.add("dvi ", "DV 4:1")
        _soundAudioFormats.add("eqal", "Frequency Equalizer")
        _soundAudioFormats.add("lpc ", "LPC 23:1")
        _soundAudioFormats.add("mixb", "8-bit Mixer")
        _soundAudioFormats.add("mixw", "16-bit Mixer")
        _soundAudioFormats.add(String.fromUtf8([0x4d, 0x53, 0x00, 0x02]), "Microsoft ADPCM")
        _soundAudioFormats.add(String.fromUtf8([0x4d, 0x53, 0x00, 0x11]), "DV IMA")
        _soundAudioFormats.add(String.fromUtf8([0x4d, 0x53, 0x00, 0x55]), "MPEG3")
        _soundAudioFormats.add("ratb", "8-bit Rate")
        _soundAudioFormats.add("ratw", "16-bit Rate")
        _soundAudioFormats.add("sour", "Sound Source")
        _soundAudioFormats.add("str1", "Iomega MPEG layer II")
        _soundAudioFormats.add("str2", "Iomega MPEG *layer II")
        _soundAudioFormats.add("str3", "Iomega MPEG **layer II")
        _soundAudioFormats.add("str4", "Iomega MPEG ***layer II")
        _soundAudioFormats.add("lpcm", "Linear Pulse Code Modulation")
        _majorBrands.add("3g2a", "3GPP2 Media (.3G2) compliant with 3GPP2 C.S0050-0 V1.0")
        _majorBrands.add("3g2b", "3GPP2 Media (.3G2) compliant with 3GPP2 C.S0050-A V1.0.0")
        _majorBrands.add("3g2c", "3GPP2 Media (.3G2) compliant with 3GPP2 C.S0050-B v1.0")
        _majorBrands.add("3ge6", "3GPP (.3GP) Release 6 MBMS Extended Presentations")
        _majorBrands.add("3ge7", "3GPP (.3GP) Release 7 MBMS Extended Presentations")
        _majorBrands.add("3gg6", "3GPP Release 6 General Profile")
        _majorBrands.add("3gp1", "3GPP Media (.3GP) Release 1 (probably non-existent)")
        _majorBrands.add("3gp2", "3GPP Media (.3GP) Release 2 (probably non-existent)")
        _majorBrands.add("3gp3", "3GPP Media (.3GP) Release 3 (probably non-existent)")
        _majorBrands.add("3gp4", "3GPP Media (.3GP) Release 4")
        _majorBrands.add("3gp5", "3GPP Media (.3GP) Release 5")
        _majorBrands.add("3gp6", "3GPP Media (.3GP) Release 6 Basic Profile")
        _majorBrands.add("3gp6", "3GPP Media (.3GP) Release 6 Progressive Download")
        _majorBrands.add("3gp6", "3GPP Media (.3GP) Release 6 Streaming Servers")
        _majorBrands.add("3gs7", "3GPP Media (.3GP) Release 7 Streaming Servers")
        _majorBrands.add("avc1", "MP4 Base w/ AVC ext [ISO 14496-12:2005]")
        _majorBrands.add("CAEP", "Canon Digital Camera")
        _majorBrands.add("caqv", "Casio Digital Camera")
        _majorBrands.add("CDes", "Convergent Design")
        _majorBrands.add("da0a", "DMB MAF w/ MPEG Layer II aud, MOT slides, DLS, JPG/PNG/MNG images")
        _majorBrands.add("da0b", "DMB MAF, extending DA0A, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("da1a", "DMB MAF audio with ER-BSAC audio, JPG/PNG/MNG images")
        _majorBrands.add("da1b", "DMB MAF, extending da1a, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("da2a", "DMB MAF aud w/ HE-AAC v2 aud, MOT slides, DLS, JPG/PNG/MNG images")
        _majorBrands.add("da2b", "DMB MAF, extending da2a, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("da3a", "DMB MAF aud with HE-AAC aud, JPG/PNG/MNG images")
        _majorBrands.add("da3b", "DMB MAF, extending da3a w/ BIFS, 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("dmb1", "DMB MAF supporting all the components defined in the specification")
        _majorBrands.add("dmpf", "Digital Media Project")
        _majorBrands.add("drc1", "Dirac (wavelet compression), encapsulated in ISO base media (MP4)")
        _majorBrands.add("dv1a", "DMB MAF vid w/ AVC vid, ER-BSAC aud, BIFS, JPG/PNG/MNG images, TS")
        _majorBrands.add("dv1b", "DMB MAF, extending dv1a, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("dv2a", "DMB MAF vid w/ AVC vid, HE-AAC v2 aud, BIFS, JPG/PNG/MNG images, TS")
        _majorBrands.add("dv2b", "DMB MAF, extending dv2a, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("dv3a", "DMB MAF vid w/ AVC vid, HE-AAC aud, BIFS, JPG/PNG/MNG images, TS")
        _majorBrands.add("dv3b", "DMB MAF, extending dv3a, with 3GPP timed text, DID, TVA, REL, IPMP")
        _majorBrands.add("dvr1", "DVB (.DVB) over RTP")
        _majorBrands.add("dvt1", "DVB (.DVB) over MPEG-2 Transport Stream")
        _majorBrands.add("F4V ", "Video for Adobe Flash Player 9+ (.F4V)")
        _majorBrands.add("F4P ", "Protected Video for Adobe Flash Player 9+ (.F4P)")
        _majorBrands.add("F4A ", "Audio for Adobe Flash Player 9+ (.F4A)")
        _majorBrands.add("F4B ", "Audio Book for Adobe Flash Player 9+ (.F4B)")
        _majorBrands.add("isc2", "ISMACryp 2.0 Encrypted File")
        _majorBrands.add("iso2", "MP4  Base Media v2 [ISO 14496-12:2005]")
        _majorBrands.add("isom", "MP4  Base Media v1 [IS0 14496-12:2003]")
        _majorBrands.add("JP2 ", "JPEG 2000 Image (.JP2) [ISO 15444-1 ?]")
        _majorBrands.add("JP20", "Unknown, from GPAC samples (prob non-existent)")
        _majorBrands.add("jpm ", "JPEG 2000 Compound Image (.JPM) [ISO 15444-6]")
        _majorBrands.add("jpx ", "JPEG 2000 w/ extensions (.JPX) [ISO 15444-2]")
        _majorBrands.add("KDDI", "3GPP2 EZmovie for KDDI 3G cellphones")
        _majorBrands.add("M4A ", "Apple iTunes AAC-LC (.M4A) Audio")
        _majorBrands.add("M4B ", "Apple iTunes AAC-LC (.M4B) Audio Book")
        _majorBrands.add("M4P ", "Apple iTunes AAC-LC (.M4P) AES Protected Audio")
        _majorBrands.add("M4V ", "Apple iTunes Video (.M4V) Video")
        _majorBrands.add("M4VH", "Apple TV (.M4V)")
        _majorBrands.add("M4VP", "Apple iPhone (.M4V)")
        _majorBrands.add("mj2s", "Motion JPEG 2000 [ISO 15444-3] Simple Profile")
        _majorBrands.add("mjp2", "Motion JPEG 2000 [ISO 15444-3] General Profile")
        _majorBrands.add("mmp4", "MPEG-4/3GPP Mobile Profile (.MP4 / .3GP) (for NTT)")
        _majorBrands.add("mp21", "MPEG-21 [ISO/IEC 21000-9]")
        _majorBrands.add("mp41", "MP4 v1 [ISO 14496-1:ch13]")
        _majorBrands.add("mp42", "MP4 v2 [ISO 14496-14]")
        _majorBrands.add("mp71", "MP4 w/ MPEG-7 Metadata [per ISO 14496-12]")
        _majorBrands.add("MPPI", "Photo Player, MAF [ISO/IEC 23000-3]")
        _majorBrands.add("mqt ", "Sony / Mobile QuickTime (.MQV) US Patent 7,477,830 (Sony Corp)")
        _majorBrands.add("MSNV", "MPEG-4 (.MP4) for SonyPSP")
        _majorBrands.add("NDAS", "MP4 v2 [ISO 14496-14] Nero Digital AAC Audio")
        _majorBrands.add("NDSC", "MPEG-4 (.MP4) Nero Cinema Profile")
        _majorBrands.add("NDSH", "MPEG-4 (.MP4) Nero HDTV Profile")
        _majorBrands.add("NDSM", "MPEG-4 (.MP4) Nero Mobile Profile")
        _majorBrands.add("NDSP", "MPEG-4 (.MP4) Nero Portable Profile")
        _majorBrands.add("NDXS", "MPEG-4 (.MP4) Nero Standard Profile")
        _majorBrands.add("NDXC", "H.264/MPEG-4 AVC (.MP4) Nero Cinema Profile")
        _majorBrands.add("NDXH", "H.264/MPEG-4 AVC (.MP4) Nero HDTV Profile")
        _majorBrands.add("NDXM", "H.264/MPEG-4 AVC (.MP4) Nero Mobile Profile")
        _majorBrands.add("NDXP", "H.264/MPEG-4 AVC (.MP4) Nero Portable Profile")
        _majorBrands.add("NDXS", "H.264/MPEG-4 AVC (.MP4) Nero Standard Profile")
        _majorBrands.add("odcf", "OMA DCF DRM Format 2.0 (OMA-TS-DRM-DCF-V2_0-20060303-A)")
        _majorBrands.add("opf2", "OMA PDCF DRM Format 2.1 (OMA-TS-DRM-DCF-V2_1-20070724-C)")
        _majorBrands.add("opx2", "OMA PDCF DRM + XBS extensions (OMA-TS-DRM_XBS-V1_0-20070529-C)")
        _majorBrands.add("pana", "Panasonic Digital Camera")
        _majorBrands.add("qt  ", "Apple QuickTime (.MOV/QT)")
        _majorBrands.add("ROSS", "Ross Video")
        _majorBrands.add("sdv ", "SD Memory Card Video")
        _majorBrands.add("ssc1", "Samsung stereoscopic, single stream (patent pending, see notes)")
        _majorBrands.add("ssc2", "Samsung stereoscopic, dual stream (patent pending, see notes)")
        _vendorIds.add(" KD ", "Kodak")
        _vendorIds.add("AR.D", "Parrot AR.Drone")
        _vendorIds.add("FFMP", "FFmpeg")
        _vendorIds.add("GIC ", "General Imaging Co.")
        _vendorIds.add("KMPI", "Konica-Minolta")
        _vendorIds.add("NIKO", "Nikon")
        _vendorIds.add("SMI ", "Sorenson Media Inc.")
        _vendorIds.add("ZORA", "Zoran Corporation")
        _vendorIds.add("appl", "Apple")
        _vendorIds.add("fe20", "Olympus (fe20)")
        _vendorIds.add("kdak", "Kodak")
        _vendorIds.add("leic", "Leica")
        _vendorIds.add("mino", "Minolta")
        _vendorIds.add("niko", "Nikon")
        _vendorIds.add("olym", "Olympus")
        _vendorIds.add("pana", "Panasonic")
        _vendorIds.add("pent", "Pentax")
        _vendorIds.add("pr01", "Olympus (pr01)")
        _vendorIds.add("sany", "Sanyo")
    }

}
public class DisposalMethod {

    public static let NOT_SPECIFIED:DisposalMethod = DisposalMethod("NOT_SPECIFIED", 0)

    public static let DO_NOT_DISPOSE:DisposalMethod = DisposalMethod("DO_NOT_DISPOSE", 1)

    public static let RESTORE_TO_BACKGROUND_COLOR:DisposalMethod = DisposalMethod("RESTORE_TO_BACKGROUND_COLOR", 2)

    public static let RESTORE_TO_PREVIOUS:DisposalMethod = DisposalMethod("RESTORE_TO_PREVIOUS", 3)

    public static let TO_BE_DEFINED:DisposalMethod = DisposalMethod("TO_BE_DEFINED", 4)

    public static let INVALID:DisposalMethod = DisposalMethod("INVALID", 5)

    private var _enum_name: String

    private var _enum_ordinal: Int32

    private init(_enum_name: String, _enum_ordinal: Int32) {
        this._enum_name = _enum_name
        this._enum_ordinal = _enum_ordinal
    }

    public static func typeOf(value: Int32): DisposalMethod {
        match (value) {
            case 0 => return NOT_SPECIFIED
            case 1 => return DO_NOT_DISPOSE
            case 2 => return RESTORE_TO_BACKGROUND_COLOR
            case 3 => return RESTORE_TO_PREVIOUS
            case 4 | 5 | 6 | 7 => return TO_BE_DEFINED
            case _ => return INVALID
        }
    }

    public func toString(): String {
        if (refEq(this,DO_NOT_DISPOSE)) {
            return "Don\'t Dispose"
        } else if (refEq(this,INVALID)) {
            return "Invalid value"
        } else if (refEq(this,NOT_SPECIFIED)) {
            return "Not Specified"
        } else if (refEq(this,RESTORE_TO_BACKGROUND_COLOR)) {
            return "Restore to Background Color"
        } else if (refEq(this,RESTORE_TO_PREVIOUS)) {
            return "Restore to Previous"
        } else if (refEq(this,TO_BE_DEFINED)) {
            return "To Be Defined"
        } else {
            return "Unimplemented DisposalMethod type"
        }
    }
}