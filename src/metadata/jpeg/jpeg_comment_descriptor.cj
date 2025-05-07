/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import metadata_extractor4cj.metadata.*


public class JpegCommentDescriptor <: TagDescriptor<JpegCommentDirectory> {
    public init(directory: JpegCommentDirectory) {
        super(directory)
    }

    public func getJpegCommentDescription(): ?String {
        return _directory.getString(JpegCommentDirectory.TAG_COMMENT)
    }
}
