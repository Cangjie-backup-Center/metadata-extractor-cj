/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import std.collection.*


public class Metadata {

    private let _directories = ArrayList<Directory>()

    public func getDirectories(): Iterable<Directory> {
        return _directories
    }

    public func getDirectoriesOfType<T>(Type: String): Collection<T> where T <: Directory {
        let directories = ArrayList<T>()
        for (dir in _directories) {
            if (Type == dir.getClassName()) {
                directories.add((dir as T).getOrThrow())
            }
        }
        return directories
    }

    /**
     * Returns the count of directories in this metadata collection.
     *
     * @return the number of unique directory types set for this metadata collection
     */
    public func getDirectoryCount(): Int64 {
        return Int64(_directories.size)
    }

    /**
     * Adds a directory to this metadata collection.
     *
     * @param directory the {@link Directory} to add into this metadata collection.
     */
    public func addDirectory<T>(directory: ?T): Unit where T <: Directory {
        if (directory.isNone()) {
            throw IllegalArgumentException("Directory may not be null.")
        }
        _directories.add(directory.getOrThrow())
    }

    public func getFirstDirectoryOfType<T>(Type: String): ?T where T <: Directory {
        for (dir in _directories) {
            if (Type == dir.getClassName()) {
                return dir as T
            }
        }
        return None
    }

    /**
     * Indicates whether an instance of the given directory type exists in this Metadata instance.
     *
     * @param type the {@link Directory} type
     * @return <code>true</code> if a {@link Directory} of the specified type exists, otherwise <code>false</code>
     */
    public func containsDirectoryOfType(Type: String): Bool {
        for (dir in _directories) {
            if (Type == dir.getClassName()) {
                return true
            }
        }
        return false
    }

    /**
     * Indicates whether any errors were reported during the reading of metadata values.
     * This value will be true if Directory.hasErrors() is true for one of the contained {@link Directory} objects.
     *
     * @return whether one of the contained directories has an error
     */
    public func hasErrors(): Bool {
        for (directory in getDirectories()) {
            if (directory.hasErrors()) {
                return true
            }
        }
        return false
    }

    public func toString(): String{
        let count = getDirectoryCount();
        let tmps = if (count == 1) {
            "directory"
        } else {
            "directories"
        }
        return "Metadata (${count} ${tmps})"
    }
}
