/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.file
import metadata_extractor4cj.metadata.*


public class FileSystemDescriptor <: TagDescriptor<FileSystemDirectory> {
    public init(directory: FileSystemDirectory) {
        super(directory)
    }

    public func getDescription(tagType: Int32): String {
        match (tagType) {
            case 2 => return getFileSizeDescription()
            case _ => return super.getDescription(tagType)
        }
    }

    private func getFileSizeDescription(): String {
        let size = _directory.getLongObject(FileSystemDirectory.TAG_FILE_SIZE)
        if (Some(size).isNone()) {
            return ""
        }
        return size.toString() + " bytes"
    }
}
