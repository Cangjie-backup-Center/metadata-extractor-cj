/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeAtomTypes {

    public static let ATOM_FILE_TYPE : String = "ftyp"

    public static let ATOM_MOVIE_HEADER : String  = "mvhd"

    public static let ATOM_VIDEO_MEDIA_INFO : String  = "vmhd"

    public static let ATOM_SOUND_MEDIA_INFO : String  = "smhd"

    public static let ATOM_BASE_MEDIA_INFO : String  = "gmhd"

    public static let ATOM_TIMECODE_MEDIA_INFO : String  = "tcmi"

    public static let ATOM_HANDLER : String  = "hdlr"

    public static let ATOM_KEYS : String  = "keys"

    public static let ATOM_DATA : String  = "data"

    public static let ATOM_SAMPLE_DESCRIPTION : String  = "stsd"

    public static let ATOM_TIME_TO_SAMPLE : String  = "stts"

    public static let ATOM_MEDIA_HEADER : String  = "mdhd"

    public static let ATOM_CANON_THUMBNAIL : String  = "CNTH"

    public static let ATOM_ADOBE_XMP : String  = "XMP_"

    public static let ATOM_TRACK_HEADER : String  = "tkhd"

    private static let _atomList : ArrayList<String> =  ArrayList<String>()

    static init(){
        _atomList.add(ATOM_FILE_TYPE)
        _atomList.add(ATOM_MOVIE_HEADER)
        _atomList.add(ATOM_VIDEO_MEDIA_INFO)
        _atomList.add(ATOM_SOUND_MEDIA_INFO)
        _atomList.add(ATOM_BASE_MEDIA_INFO)
        _atomList.add(ATOM_TIMECODE_MEDIA_INFO)
        _atomList.add(ATOM_HANDLER)
        _atomList.add(ATOM_KEYS)
        _atomList.add(ATOM_DATA)
        _atomList.add(ATOM_SAMPLE_DESCRIPTION)
        _atomList.add(ATOM_TIME_TO_SAMPLE)
        _atomList.add(ATOM_MEDIA_HEADER)
        _atomList.add(ATOM_CANON_THUMBNAIL)
        _atomList.add(ATOM_ADOBE_XMP)
        _atomList.add(ATOM_TRACK_HEADER)
    }
}
