/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeContainerTypes {

    public static let ATOM_MOVIE = "moov"

    public static let ATOM_USER_DATA = "udta"

    public static let ATOM_TRACK = "trak"

    public static let ATOM_MEDIA = "mdia"

    public static let ATOM_MEDIA_INFORMATION = "minf"

    public static let ATOM_SAMPLE_TABLE = "stbl"

    public static let ATOM_METADATA_LIST = "ilst"

    public static let ATOM_METADATA = "meta"

    public static let ATOM_COMPRESSED_MOVIE = "cmov"

    public static let ATOM_MEDIA_TEXT = "text"

    public static let ATOM_MEDIA_SUBTITLE = "sbtl"

    public static let ATOM_MEDIA_BASE = "gmhd"

    private static let _containerList = ArrayList<String>()

    static init(){
        _containerList.add(ATOM_MOVIE)
        _containerList.add(ATOM_USER_DATA)
        _containerList.add(ATOM_TRACK)
        _containerList.add(ATOM_MEDIA)
        _containerList.add(ATOM_MEDIA_INFORMATION)
        _containerList.add(ATOM_SAMPLE_TABLE)
        _containerList.add(ATOM_METADATA)
        _containerList.add(ATOM_METADATA_LIST)
        _containerList.add(ATOM_COMPRESSED_MOVIE)
        _containerList.add(ATOM_MEDIA_TEXT)
        _containerList.add(ATOM_MEDIA_SUBTITLE)
        _containerList.add(ATOM_MEDIA_BASE)
    }
}
