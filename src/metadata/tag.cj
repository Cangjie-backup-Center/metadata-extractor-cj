/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata
import std.convert.*


public class Tag {
    private let _tagType: Int32

    private let _directory: Directory

    public init(tagType: Int32, directory: Directory) {
        _tagType = tagType
        _directory = directory
    }

    /**
     * Gets the tag type as an int
     *
     * @return the tag type as an int
     */
    public func getTagType(): Int32 {
        return _tagType
    }

    public func getTagTypeHex(): String {
        return _tagType.format("#x")
    }

    public func getDescription(): String {
        return _directory.getDescription(_tagType)
    }

    /**
     * Get whether this tag has a name.
     *
     * If <code>true</code>, it may be accessed via {@link #getTagName}.
     * If <code>false</code>, {@link #getTagName} will return a string resembling <code>"Unknown tag (0x1234)"</code>.
     *
     * @return whether this tag has a name
     */
    public func hasTagName(): Bool {
        return _directory.hasTagName(_tagType)
    }

    /**
     * Get the name of the tag, such as <code>Aperture</code>, or
     * <code>InteropVersion</code>.
     *
     * @return the tag's name
     */
    public func getTagName(): String {
        return _directory.getTagName(_tagType)
    }

    /**
     * Get the name of the {@link com.drew.metadata.Directory} in which the tag exists, such as
     * <code>Exif</code>, <code>GPS</code> or <code>Interoperability</code>.
     *
     * @return name of the {@link com.drew.metadata.Directory} in which this tag exists
     */
    public func getDirectoryName(): String {
        return _directory.getName()
    }

    public func toString(): String {
        var description = getDescription()
        if(Some(description).isNone()) {
             description = (_directory.getString(getTagType())) + " (unable to formulate description)"
        }
        return "[" + (_directory.getName()) + "] " + (getTagName()) + " - " + (description)

    }
}
