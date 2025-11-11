/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public class HeifBoxTypes {

    public static let BOX_FILE_TYPE:String = "ftyp"

    public static let BOX_PRIMARY_ITEM:String = "pitm"

    public static let BOX_ITEM_PROTECTION:String = "ipro"

    public static let BOX_ITEM_INFO:String = "iinf"

    public static let BOX_ITEM_LOCATION:String = "iloc"

    public static let BOX_HANDLER:String = "hdlr"

    public static let BOX_HVC1:String = "hvc1"

    public static let BOX_IMAGE_SPATIAL_EXTENTS:String = "ispe"

    public static let BOX_AUXILIARY_TYPE_PROPERTY:String = "auxC"

    public static let BOX_IMAGE_ROTATION:String = "irot"

    public static let BOX_COLOUR_INFO:String = "colr"

    public static let BOX_PIXEL_INFORMATION:String = "pixi"

    private static let _boxList:ArrayList<String> = ArrayList<String>()

    static init(){
        _boxList.add(BOX_FILE_TYPE)
        _boxList.add(BOX_ITEM_PROTECTION)
        _boxList.add(BOX_PRIMARY_ITEM)
        _boxList.add(BOX_ITEM_INFO)
        _boxList.add(BOX_ITEM_LOCATION)
        _boxList.add(BOX_HANDLER)
        _boxList.add(BOX_HVC1)
        _boxList.add(BOX_IMAGE_SPATIAL_EXTENTS)
        _boxList.add(BOX_AUXILIARY_TYPE_PROPERTY)
        _boxList.add(BOX_IMAGE_ROTATION)
        _boxList.add(BOX_COLOUR_INFO)
        _boxList.add(BOX_PIXEL_INFORMATION)
    }
}
