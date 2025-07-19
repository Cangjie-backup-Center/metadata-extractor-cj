/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging


public class HeifHandlerFactory {
    private static let HANDLER_PICTURE = "pict"

    private var caller: IheifHandler 

    public init(caller: IheifHandler) {
        this.caller = caller
    }

    public func getHandler(box: HandlerBox, metadata: Metadata): IheifHandler {
        let Type = box.getHandlerType()
        if (Type == HANDLER_PICTURE) {
            return HeifPictureHandler(metadata)
        }
        return caller
    }
}
