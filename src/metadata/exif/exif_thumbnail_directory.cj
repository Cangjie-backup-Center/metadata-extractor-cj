/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class ExifThumbnailDirectory <: ExifDirectoryBase {

    private static let _class_Name = "ExifThumbnailDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TAG_THUMBNAIL_OFFSET :Int32 = 0x0201

    public static let TAG_THUMBNAIL_LENGTH :Int32  = 0x0202

    public static let TAG_THUMBNAIL_COMPRESSION :Int32  = 0x0103

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        addExifTagNames(_tagNameMap)
        _tagNameMap.add(TAG_THUMBNAIL_OFFSET, "Thumbnail Offset")
        _tagNameMap.add(TAG_THUMBNAIL_LENGTH, "Thumbnail Length")
    }

    private let _exifStartOffset: Int32

    public init(exifStartOffset: Int32) {
        super()
        _exifStartOffset = exifStartOffset
        this.setDescriptor(ExifThumbnailDescriptor(this))
    }

    public override func getName(): String {
        return "Exif Thumbnail"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    /**
     * Gets the offset at which the Exif data stream commenced within any containing stream.
     */
    public func getExifStartOffset(): Int32 {
        return _exifStartOffset
    }

    /**
     * Returns the offset to thumbnail data within the outermost data stream.
     *
     * The value for <code>TagThumbnailOffset</code> is relative to the Exif data stream.
     * Generally, consumers of thumbnail data need this value relative to the outermost stream,
     * so that the thumbnail data may be extracted from that stream.
     *
     * This property adds the value of <code>ExifStartOffset</code> to this tag's value in order
     * to produce that value.
     *
     * Returns <code>null</code> when the tag is not defined in this directory.
     */
    public func getAdjustedThumbnailOffset(): ?Int32 {
        if(let Some(v) <- this.getString(TAG_THUMBNAIL_OFFSET)){
            return Int32.parse(v) + _exifStartOffset
        }
        return None   
    }
}
