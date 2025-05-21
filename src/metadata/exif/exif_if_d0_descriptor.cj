/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifIFD0Descriptor <: ExifDescriptorBase<ExifIFD0Directory> {

    private static let _class_Name = "ExifIFD0Descriptor"

    public func getClassName():String {
        return _class_Name
    }

    public init(directory: ExifIFD0Directory) {
        super(directory)
    }
}
