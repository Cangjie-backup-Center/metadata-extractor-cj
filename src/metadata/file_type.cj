/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata


public class FileType {

    public static let Unknown:FileType = FileType("Unknown",0,"Unknown","Unknown","null",Array<String>())

    public static let Jpeg:FileType = FileType("Jpeg",1, "JPEG", "Joint Photographic Experts Group", "image/jpeg", ["jpg", "jpeg", "jpe"])
    
    public static let Png:FileType = FileType("Png",2, "PNG", "Portable Network Graphics", "image/png", ["png"])
        
    public static let Mp3:FileType = FileType("Mp3",3, "MP3", "MPEG Audio Layer III", "audio/mpeg", ["mp3"])
    
    public static let Bmp:FileType = FileType("Bmp",4, "BMP", "Device Independent Bitmap", "image/bmp", ["bmp"])
    
    public static let Mp4:FileType = FileType("Mp4",5, "MP4", "MPEG-4 Part 14", "video/mp4", ["mp4", "m4a", "m4p", "m4b", "m4r", "m4v"])

    public static let QuickTime:FileType = FileType("QuickTime", 6, "MOV", "QuickTime Movie", "video/quicktime", ["mov", "qt"])

    public static let Heif:FileType = FileType("Heif", 7, "HEIF", "High Efficiency Image File Format", "image/heif", ["heif", "heic"])

    public static let Crx:FileType = FileType("Crx", 8, "CRX", "Canon Camera Raw", "null", ["cr3", "crm"])

    public static let Gif:FileType = FileType("Gif",9, "GIF", "Graphics Interchange Format", "image/gif", ["gif"])

    public static let Riff:FileType = FileType("Riff",10, "RIFF", "Resource Interchange File Format", "", [""])

    public static let Wav:FileType = FileType("Wav",11, "Wav", "Waveform Audio File Format", "audio/vnd.wave", ["wav", "wave"])

    public static let Avi:FileType = FileType("Avi",12, "AVI", "Audio Video Interleaved", "video/vnd.avi", ["avi"])

    public static let WebP:FileType = FileType("WebP",13, "WebP", "WebP", "image/webp", ["webp"])

    public static let Pcx:FileType = FileType("Pcx",14, "PCX", "PiCture eXchange", "image/x-pcx", ["pcx"])

    public static let Ico:FileType = FileType("Ico",15, "ICO", "Windows Icon", "image/x-icon", ["ico"])

    public static let Eps:FileType = FileType("EPS",16, "EPS", "Encapsulated PostScript", "application/postscript", ["eps","epsf","epsi"])

    public static let Psd:FileType = FileType("Psd",17, "Psd", "Photoshop Document", "image/vnd.adobe.photoshop", ["psd"])

    public static let Raf:FileType = FileType("Raf",18, "Raf", "FujiFilm Camera Raw", "null", ["heif", "heic"])

    public static let HEIF:FileType = FileType("HEIF",19, "HEIF", "High Efficiency Image File Format", "image/heif", ["raf"])

    public static let Tiff:FileType = FileType("Tiff",20, "Tiff", "Tagged Image File Format", "image/tiff", ["tiff","tif"])

    public static let Arw:FileType = FileType("Arw",21, "Arw", "Sony Camera Raw", "null", ["arw"])

    public static let Crw:FileType = FileType("Crw",22, "Crw", "Canon Camera Raw", "null", ["crw"])

    public static let Cr2:FileType = FileType("Cr2",23, "Cr2", "Canon Camera Raw", "null", ["cr2"])

    public static let Orf:FileType = FileType("Orf",24, "Orf", "Olympus Camera Raw", "null", ["orf"])

    public static let Nef:FileType = FileType("Nef",25, "Nef", "Nikon Camera Raw", "null", ["nef"])

    public static let Rw2:FileType = FileType("Rw2",26, "Rw2", "Panasonic Camera Raw", "null", ["rw2"])

    public static let CRX:FileType = FileType("CRX",27, "CRX", "Canon Camera Raw", "null", ["cr3","crm"])


    private var _enum_name: String

    private var _enum_ordinal: Int64
    
    private var _name: String

    private var _longName: String

    private var _mimeType: String

    private var _extensions: Array<String>



    init(_enum_name: String, _enum_ordinal: Int64, name: String, longName: String, mimeType: String, extensions: Array<String>) {
        this._enum_name = _enum_name
        this._enum_ordinal = _enum_ordinal
        this._name = name
        this._longName = longName
        this._mimeType = mimeType
        this._extensions = extensions
    }

    public func getName():String
    {
        return _name;
    }

    public func getLongName():String
    {
        return _longName;
    }
    public func getMimeType():String
    {
        return _mimeType;
    }

    public func getCommonExtension():String
    {
        if(Some(_extensions).isNone() || _extensions.size == 0){
            return "null"
        }
        return _extensions[0]
    }

    public func getAllExtensions():Array<String>
    {
        return _extensions;
    }
}

