/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class ExifDirectoryConstant <:  ExifDirectoryBase {

    public init() {
    }

    public func getClassName():String {
        return "ExifDirectoryConstant"
    }

    public func getName():String {
        return "ExifDirectoryConstant"
    }

    public func getTagNameMap(): HashMap<Int32, String> {
        return HashMap<Int32, String>()
    }
}