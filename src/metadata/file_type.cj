/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata


public class FileType {

    public static let Unknown = FileType("Unknown",0,"Unknown","Unknown","null",Array<String>())

    public static let Jpeg = FileType("Jpeg",1, "JPEG", "Joint Photographic Experts Group", "image/jpeg", ["jpg", "jpeg", "jpe"])
    
    public static let Png = FileType("Png",4, "PNG", "Portable Network Graphics", "image/png", ["png"])
        
    public static let Mp3 = FileType("Mp3",17, "MP3", "MPEG Audio Layer III", "audio/mpeg", ["mp3"])
    
    public static let Bmp = FileType("Bmp",5, "BMP", "Device Independent Bitmap", "image/bmp", ["bmp"])

    public static let Gif = FileType("Gif",6, "GIF", "Graphics Interchange Format", "image/gif", ["gif"])

    private let _name: String

    private let _longName: String

    private let _mimeType: String

    private let _extensions: Array<String>



    init(_enum_name: String, _enum_ordinal: Int64, name: String, longName: String, mimeType: String, extensions: Array<String>) {
        _name = name
        _longName = longName
        _mimeType = mimeType
        _extensions = extensions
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

