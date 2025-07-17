/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public class HeifContainerTypes {

    public static let BOX_METADATA = "meta"

    public static let BOX_IMAGE_PROPERTY = "iprp"

    public static let BOX_ITEM_PROPERTY = "ipco"

    public static let BOX_MEDIA_DATA = "mdat"

    private static let _containerList = ArrayList<String>()

    static init(){
        _containerList.add(BOX_METADATA)
        _containerList.add(BOX_IMAGE_PROPERTY)
        _containerList.add(BOX_ITEM_PROPERTY)
    }
}
