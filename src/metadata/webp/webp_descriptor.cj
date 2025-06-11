/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.webp


public class WebpDescriptor <: TagDescriptor<WebpDirectory> {

    public init(directory: WebpDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): ?String {
        match (tagType) {
            case _ => return super.getDescription(tagType)
        }
    }
}
