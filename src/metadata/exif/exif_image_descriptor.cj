/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifImageDescriptor <: ExifDescriptorBase<ExifImageDirectory> {
    private static let _class_Name = "ExifImageDescriptor"

    public func getClassName():String {
        return _class_Name
    }
    
    public init(directory: ExifImageDirectory) {
        super(directory)
    }
}
