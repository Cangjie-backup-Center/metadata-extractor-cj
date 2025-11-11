/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public class HeifContainerTypes {

    public static let BOX_METADATA:String = "meta"

    public static let BOX_IMAGE_PROPERTY:String = "iprp"

    public static let BOX_ITEM_PROPERTY:String = "ipco"

    public static let BOX_MEDIA_DATA:String = "mdat"

    private static let _containerList:ArrayList<String> = ArrayList<String>()

    static init(){
        _containerList.add(BOX_METADATA)
        _containerList.add(BOX_IMAGE_PROPERTY)
        _containerList.add(BOX_ITEM_PROPERTY)
    }
}
