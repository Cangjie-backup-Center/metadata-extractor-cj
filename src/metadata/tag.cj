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
        let tmps = _tagType.format("#x").toArray()
        let src = Array<Byte>(6,repeat:0)
        var datss: String
        if (tmps.size < 6) {
            src[0] = tmps[0]
            src[1] = tmps[1]
            let lengths = 6 - tmps.size
            for (i in 2..(lengths + 2)) {
                src[i] = "0".toArray()[0]
            }
            for (i in (lengths + 2)..6) {
                src[i] = tmps[i-lengths]
            }
            datss = unsafe {String.fromUtf8Unchecked(src)}
        } else {
            datss = _tagType.format("#x")
        } 
        return datss
    }

    public func getDescription(): ?String {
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
        var description = ""
        try{
            if(let Some(des) <- getDescription()) {
                description = des
            }else if(let Some(d) <- _directory.getString(getTagType())) {
                description = "${d} (unable to formulate description)"
            }
        }catch(e:Exception){
            println(e)
        }
        return "[" + (_directory.getName()) + "] " + (getTagName()) + " - " + (description)
    }
}
