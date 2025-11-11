/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.file
import std.fs.*
import std.io.*
import metadata_extractor4cj.metadata.*


public class FileSystemMetadataReader {

    public func read(file: File, metadata: Metadata): Unit {

        if (!file.info.isRegular()) {
            throw MetadataException("File object must reference a file")
        }
        if (!exists(file.info.path)) {
            throw MetadataException("File does not exist")
        }
        if (!file.info.canRead()) {
            throw MetadataException("File is not readable")
        }
        var directory = metadata.getFirstDirectoryOfType("FileSystemDirectory")
        if (directory.isNone()) {
            directory = FileSystemDirectory()
            metadata.addDirectory(directory.getOrThrow())
        }
        directory.getOrThrow().setString(FileSystemDirectory.TAG_FILE_NAME, file.info.name)
        directory.getOrThrow().setLong(FileSystemDirectory.TAG_FILE_SIZE, file.info.size)
        directory.getOrThrow().setDate(FileSystemDirectory.TAG_FILE_MODIFIED_DATE, file.info.lastModificationTime)
    }
}
