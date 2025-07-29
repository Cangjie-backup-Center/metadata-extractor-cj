/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeMetadataDirectory <: QuickTimeDirectory {
    private static let _class_Name = "QuickTimeMetadataDirectory"

    public func getClassName():String {
        return _class_Name
    }
    public static let TAG_ALBUM: Int32  = 0x0500

    public static let TAG_ARTIST: Int32  = 0x0501

    public static let TAG_ARTWORK: Int32  = 0x0502

    public static let TAG_AUTHOR: Int32  = 0x0503

    public static let TAG_COMMENT: Int32  = 0x0504

    public static let TAG_COPYRIGHT: Int32  = 0x0505

    public static let TAG_CREATION_DATE: Int32  = 0x0506

    public static let TAG_DESCRIPTION: Int32  = 0x0507

    public static let TAG_DIRECTOR: Int32  = 0x0508

    public static let TAG_TITLE: Int32  = 0x0509

    public static let TAG_GENRE: Int32  = 0x050A

    public static let TAG_INFORMATION: Int32  = 0x050B

    public static let TAG_KEYWORDS: Int32  = 0x050C

    public static let TAG_LOCATION_ISO6709: Int32  = 0x050D

    public static let TAG_PRODUCER: Int32  = 0x050E

    public static let TAG_PUBLISHER: Int32  = 0x050F

    public static let TAG_SOFTWARE: Int32  = 0x0510

    public static let TAG_YEAR: Int32  = 0x0511

    public static let TAG_COLLECTION_USER: Int32  = 0x0512

    public static let TAG_RATING_USER: Int32  = 0x0513

    public static let TAG_LOCATION_NAME: Int32  = 0x0514

    public static let TAG_LOCATION_BODY: Int32  = 0x0515

    public static let TAG_LOCATION_NOTE: Int32  = 0x0516

    public static let TAG_LOCATION_ROLE: Int32  = 0x0517

    public static let TAG_LOCATION_DATE: Int32  = 0x0518

    public static let TAG_DIRECTION_FACING: Int32  = 0x0519

    public static let TAG_DIRECTION_MOTION: Int32  = 0x051A

    public static let TAG_DISPLAY_NAME: Int32  = 0x051B

    public static let TAG_CONTENT_IDENTIFIER: Int32  = 0x051C

    public static let TAG_MAKE: Int32  = 0x051D

    public static let TAG_MODEL: Int32  = 0x051E

    public static let TAG_ORIGINATING_SIGNATURE: Int32  = 0x051F

    public static let TAG_PIXEL_DENSITY: Int32  = 0x0520

    public init() {
        super()
        this.setDescriptor(QuickTimeMetadataDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static let _tagIntegerMap = HashMap<String, Int32>()

    static init() {
        _tagIntegerMap.add("com.apple.quicktime.album", TAG_ALBUM)
        _tagIntegerMap.add("com.apple.quicktime.artist", TAG_ARTIST)
        _tagIntegerMap.add("com.apple.quicktime.artwork", TAG_ARTWORK)
        _tagIntegerMap.add("com.apple.quicktime.author", TAG_AUTHOR)
        _tagIntegerMap.add("com.apple.quicktime.comment", TAG_COMMENT)
        _tagIntegerMap.add("com.apple.quicktime.copyright", TAG_COPYRIGHT)
        _tagIntegerMap.add("com.apple.quicktime.creationdate", TAG_CREATION_DATE)
        _tagIntegerMap.add("com.apple.quicktime.description", TAG_DESCRIPTION)
        _tagIntegerMap.add("com.apple.quicktime.director", TAG_DIRECTOR)
        _tagIntegerMap.add("com.apple.quicktime.title", TAG_TITLE)
        _tagIntegerMap.add("com.apple.quicktime.genre", TAG_GENRE)
        _tagIntegerMap.add("com.apple.quicktime.information", TAG_INFORMATION)
        _tagIntegerMap.add("com.apple.quicktime.keywords", TAG_KEYWORDS)
        _tagIntegerMap.add("com.apple.quicktime.location.ISO6709", TAG_LOCATION_ISO6709)
        _tagIntegerMap.add("com.apple.quicktime.producer", TAG_PRODUCER)
        _tagIntegerMap.add("com.apple.quicktime.publisher", TAG_PUBLISHER)
        _tagIntegerMap.add("com.apple.quicktime.software", TAG_SOFTWARE)
        _tagIntegerMap.add("com.apple.quicktime.year", TAG_YEAR)
        _tagIntegerMap.add("com.apple.quicktime.collection.user", TAG_COLLECTION_USER)
        _tagIntegerMap.add("com.apple.quicktime.rating.user", TAG_RATING_USER)
        _tagIntegerMap.add("com.apple.quicktime.location.name", TAG_LOCATION_NAME)
        _tagIntegerMap.add("com.apple.quicktime.location.body", TAG_LOCATION_BODY)
        _tagIntegerMap.add("com.apple.quicktime.location.note", TAG_LOCATION_NOTE)
        _tagIntegerMap.add("com.apple.quicktime.location.role", TAG_LOCATION_ROLE)
        _tagIntegerMap.add("com.apple.quicktime.location.date", TAG_LOCATION_DATE)
        _tagIntegerMap.add("com.apple.quicktime.direction.facing", TAG_DIRECTION_FACING)
        _tagIntegerMap.add("com.apple.quicktime.direction.motion", TAG_DIRECTION_MOTION)
        _tagIntegerMap.add("com.apple.quicktime.displayname", TAG_DISPLAY_NAME)
        _tagIntegerMap.add("com.apple.quicktime.content.identifier", TAG_CONTENT_IDENTIFIER)
        _tagIntegerMap.add("com.apple.quicktime.make", TAG_MAKE)
        _tagIntegerMap.add("com.apple.quicktime.model", TAG_MODEL)
        _tagIntegerMap.add("com.apple.photos.originating.signature", TAG_ORIGINATING_SIGNATURE)
        _tagIntegerMap.add("com.apple.quicktime.pixeldensity", TAG_PIXEL_DENSITY)
        _tagIntegerMap.add("----", 0x0400)
        _tagIntegerMap.add("@PST", 0x0401)
        _tagIntegerMap.add("@ppi", 0x0402)
        _tagIntegerMap.add("@pti", 0x0403)
        _tagIntegerMap.add("@sti", 0x0404)
        _tagIntegerMap.add("AACR", 0x0405)
        _tagIntegerMap.add("CDEK", 0x0406)
        _tagIntegerMap.add("CDET", 0x0407)
        _tagIntegerMap.add("GUID", 0x0408)
        _tagIntegerMap.add("VERS", 0x0409)
        _tagIntegerMap.add("aART", 0x040A)
        _tagIntegerMap.add("akID", 0x040B)
        _tagIntegerMap.add("albm", 0x040C)
        _tagIntegerMap.add("apID", 0x040D)
        _tagIntegerMap.add("atID", 0x040E)
        _tagIntegerMap.add("auth", 0x040F)
        _tagIntegerMap.add("catg", 0x0410)
        _tagIntegerMap.add("cnID", 0x0411)
        _tagIntegerMap.add("covr", 0x0412)
        _tagIntegerMap.add("cpil", 0x0413)
        _tagIntegerMap.add("cprt", 0x0414)
        _tagIntegerMap.add("desc", 0x0415)
        _tagIntegerMap.add("disk", 0x0416)
        _tagIntegerMap.add("dscp", 0x0417)
        _tagIntegerMap.add("egid", 0x0418)
        _tagIntegerMap.add("geID", 0x0419)
        _tagIntegerMap.add("gnre", 0x041A)
        _tagIntegerMap.add("grup", 0x041B)
        _tagIntegerMap.add("gshh", 0x041C)
        _tagIntegerMap.add("gspm", 0x041D)
        _tagIntegerMap.add("gspu", 0x041E)
        _tagIntegerMap.add("gssd", 0x041F)
        _tagIntegerMap.add("gsst", 0x0420)
        _tagIntegerMap.add("gstd", 0x0421)
        _tagIntegerMap.add("hdvd", 0x0422)
        _tagIntegerMap.add("itnu", 0x0423)
        _tagIntegerMap.add("keyw", 0x0424)
        _tagIntegerMap.add("ldes", 0x0425)
        _tagIntegerMap.add("pcst", 0x0426)
        _tagIntegerMap.add("perf", 0x0427)
        _tagIntegerMap.add("pgap", 0x0428)
        _tagIntegerMap.add("plID", 0x0429)
        _tagIntegerMap.add("prID", 0x042A)
        _tagIntegerMap.add("purd", 0x042B)
        _tagIntegerMap.add("purl", 0x042C)
        _tagIntegerMap.add("rate", 0x042D)
        _tagIntegerMap.add("rldt", 0x042E)
        _tagIntegerMap.add("rtng", 0x042F)
        _tagIntegerMap.add("sfID", 0x0430)
        _tagIntegerMap.add("soaa", 0x0431)
        _tagIntegerMap.add("soal", 0x0432)
        _tagIntegerMap.add("soar", 0x0433)
        _tagIntegerMap.add("soco", 0x0434)
        _tagIntegerMap.add("sonm", 0x0435)
        _tagIntegerMap.add("sosn", 0x0436)
        _tagIntegerMap.add("stik", 0x0437)
        _tagIntegerMap.add("titl", 0x0438)
        _tagIntegerMap.add("tmpo", 0x0439)
        _tagIntegerMap.add("trkn", 0x043A)
        _tagIntegerMap.add("tven", 0x043B)
        _tagIntegerMap.add("tves", 0x043C)
        _tagIntegerMap.add("tvnn", 0x043D)
        _tagIntegerMap.add("tvsh", 0x043E)
        _tagIntegerMap.add("tvsn", 0x043F)
        _tagIntegerMap.add("yrrc", 0x0440)
        _tagIntegerMap.add("ART", 0x0441)
        _tagIntegerMap.add("alb", 0x0442)
        _tagIntegerMap.add("cmt", 0x0443)
        _tagIntegerMap.add("com", 0x0444)
        _tagIntegerMap.add("cpy", 0x0445)
        _tagIntegerMap.add("day", 0x0446)
        _tagIntegerMap.add("des", 0x0447)
        _tagIntegerMap.add("enc", 0x0448)
        _tagIntegerMap.add("gen", 0x0449)
        _tagIntegerMap.add("grp", 0x044A)
        _tagIntegerMap.add("lyr", 0x044B)
        _tagIntegerMap.add("nam", 0x044C)
        _tagIntegerMap.add("nrt", 0x044D)
        _tagIntegerMap.add("pub", 0x044E)
        _tagIntegerMap.add("too", 0x044F)
        _tagIntegerMap.add("trk", 0x0450)
        _tagIntegerMap.add("wrt", 0x0451)
        _tagNameMap.add(TAG_ALBUM, "Album")
        _tagNameMap.add(TAG_ARTIST, "Artist")
        _tagNameMap.add(TAG_ARTWORK, "Artwork")
        _tagNameMap.add(TAG_AUTHOR, "Author")
        _tagNameMap.add(TAG_COMMENT, "Comment")
        _tagNameMap.add(TAG_COPYRIGHT, "Copyright")
        _tagNameMap.add(TAG_CREATION_DATE, "Creation Date")
        _tagNameMap.add(TAG_DESCRIPTION, "Description")
        _tagNameMap.add(TAG_DIRECTOR, "Director")
        _tagNameMap.add(TAG_TITLE, "Title")
        _tagNameMap.add(TAG_GENRE, "Genre")
        _tagNameMap.add(TAG_INFORMATION, "Information")
        _tagNameMap.add(TAG_KEYWORDS, "Keywords")
        _tagNameMap.add(TAG_LOCATION_ISO6709, "ISO 6709")
        _tagNameMap.add(TAG_PRODUCER, "Producer")
        _tagNameMap.add(TAG_PUBLISHER, "Publisher")
        _tagNameMap.add(TAG_SOFTWARE, "Software")
        _tagNameMap.add(TAG_YEAR, "Year")
        _tagNameMap.add(TAG_COLLECTION_USER, "Collection User")
        _tagNameMap.add(TAG_RATING_USER, "Rating User")
        _tagNameMap.add(TAG_LOCATION_NAME, "Location Name")
        _tagNameMap.add(TAG_LOCATION_BODY, "Location Body")
        _tagNameMap.add(TAG_LOCATION_NOTE, "Location Note")
        _tagNameMap.add(TAG_LOCATION_ROLE, "Location Role")
        _tagNameMap.add(TAG_LOCATION_DATE, "Location Date")
        _tagNameMap.add(TAG_DIRECTION_FACING, "Direction Facing")
        _tagNameMap.add(TAG_DIRECTION_MOTION, "Direction Motion")
        _tagNameMap.add(TAG_DISPLAY_NAME, "Display Name")
        _tagNameMap.add(TAG_CONTENT_IDENTIFIER, "Content Identifier")
        _tagNameMap.add(TAG_MAKE, "Make")
        _tagNameMap.add(TAG_MODEL, "Model")
        _tagNameMap.add(TAG_ORIGINATING_SIGNATURE, "Originating Signature")
        _tagNameMap.add(TAG_PIXEL_DENSITY, "Pixel Density")
        _tagNameMap.add(0x0400, "iTunes Info")
        _tagNameMap.add(0x0401, "Parent Short Title")
        _tagNameMap.add(0x0402, "Parent Product ID")
        _tagNameMap.add(0x0403, "Parent Title")
        _tagNameMap.add(0x0404, "Short Title")
        _tagNameMap.add(0x0405, "Unknown_AACR?")
        _tagNameMap.add(0x0406, "Unknown_CDEK?")
        _tagNameMap.add(0x0407, "Unknown_CDET?")
        _tagNameMap.add(0x0408, "GUID")
        _tagNameMap.add(0x0409, "Product Version")
        _tagNameMap.add(0x040A, "Album Artist")
        _tagNameMap.add(0x040B, "Apple Store Account Type")
        _tagNameMap.add(0x040C, "Album")
        _tagNameMap.add(0x040D, "Apple Store Account")
        _tagNameMap.add(0x040E, "Album Title ID")
        _tagNameMap.add(0x040F, "Author")
        _tagNameMap.add(0x0410, "Category")
        _tagNameMap.add(0x0411, "Apple Store Catalog ID")
        _tagNameMap.add(0x0412, "Cover Art")
        _tagNameMap.add(0x0413, "Compilation")
        _tagNameMap.add(0x0414, "Copyright")
        _tagNameMap.add(0x0415, "Description")
        _tagNameMap.add(0x0416, "Disk Number")
        _tagNameMap.add(0x0417, "Description")
        _tagNameMap.add(0x0418, "Episode Global Unique ID")
        _tagNameMap.add(0x0419, "Genre ID")
        _tagNameMap.add(0x041A, "Genre")
        _tagNameMap.add(0x041B, "Grouping")
        _tagNameMap.add(0x041C, "Google Host Header")
        _tagNameMap.add(0x041D, "Google Ping Message")
        _tagNameMap.add(0x041E, "Google Ping URL")
        _tagNameMap.add(0x041F, "Google Source Data")
        _tagNameMap.add(0x0420, "Google Start Time")
        _tagNameMap.add(0x0421, "Google Track Duration")
        _tagNameMap.add(0x0422, "HD Video")
        _tagNameMap.add(0x0423, "iTunes U")
        _tagNameMap.add(0x0424, "Keyword")
        _tagNameMap.add(0x0425, "Long Description")
        _tagNameMap.add(0x0426, "Podcast")
        _tagNameMap.add(0x0427, "Performer")
        _tagNameMap.add(0x0428, "Play Gap")
        _tagNameMap.add(0x0429, "Play List ID")
        _tagNameMap.add(0x042A, "Product ID")
        _tagNameMap.add(0x042B, "Purchase Date")
        _tagNameMap.add(0x042C, "Podcast URL")
        _tagNameMap.add(0x042D, "Rating Percent")
        _tagNameMap.add(0x042E, "Release Date")
        _tagNameMap.add(0x042F, "Rating")
        _tagNameMap.add(0x0430, "Apple Store Country")
        _tagNameMap.add(0x0431, "Sort Album Artist")
        _tagNameMap.add(0x0432, "Sort Album")
        _tagNameMap.add(0x0433, "Sort Artist")
        _tagNameMap.add(0x0434, "Sort Composer")
        _tagNameMap.add(0x0435, "Sort Name")
        _tagNameMap.add(0x0436, "Sort Show")
        _tagNameMap.add(0x0437, "Media Type")
        _tagNameMap.add(0x0438, "Title")
        _tagNameMap.add(0x0439, "Beats Per Minute")
        _tagNameMap.add(0x043A, "Track Number")
        _tagNameMap.add(0x043B, "TV Episode ID")
        _tagNameMap.add(0x043C, "TV Episode")
        _tagNameMap.add(0x043D, "TV Network Name")
        _tagNameMap.add(0x043E, "TV Show")
        _tagNameMap.add(0x043F, "TV Season")
        _tagNameMap.add(0x0440, "Year")
        _tagNameMap.add(0x0441, "Artist")
        _tagNameMap.add(0x0442, "Album")
        _tagNameMap.add(0x0443, "Comment")
        _tagNameMap.add(0x0444, "Composer")
        _tagNameMap.add(0x0445, "Copyright")
        _tagNameMap.add(0x0446, "Content Create Date")
        _tagNameMap.add(0x0447, "Description")
        _tagNameMap.add(0x0448, "Encoded By")
        _tagNameMap.add(0x0449, "Genre")
        _tagNameMap.add(0x044A, "Grouping")
        _tagNameMap.add(0x044B, "Lyrics")
        _tagNameMap.add(0x044C, "Title")
        _tagNameMap.add(0x044D, "Narrator")
        _tagNameMap.add(0x044E, "Publisher")
        _tagNameMap.add(0x044F, "Encoder")
        _tagNameMap.add(0x0450, "Track")
        _tagNameMap.add(0x0451, "Composer")
    }

    public override func getName(): String {
        return "QuickTime Metadata"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
