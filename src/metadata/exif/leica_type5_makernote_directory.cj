/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class LeicaType5MakernoteDirectory <: Directory {

    private static let _class_Name = "LeicaType5MakernoteDirectory"

    public static let TagLensModel: Int32 = 0x0303

    public static let TagOriginalFileName: Int32 = 0x0407

    public static let TagOriginalDirectory: Int32 = 0x0408

    public static let TagExposureMode: Int32 = 0x040d

    public static let TagShotInfo: Int32 = 0x0410

    public static let TagFilmMode: Int32 = 0x0412

    public static let TagWbRgbLevels: Int32 = 0x0413

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagLensModel, "Lens Model")
        _tagNameMap.add(TagOriginalFileName, "Original File Name")
        _tagNameMap.add(TagOriginalDirectory, "Original Directory")
        _tagNameMap.add(TagExposureMode, "Exposure Mode")
        _tagNameMap.add(TagShotInfo, "Shot Info")
        _tagNameMap.add(TagFilmMode, "Film Mode")
        _tagNameMap.add(TagWbRgbLevels, "WB RGB Levels")
    }

    public init() {
        super()
        this.setDescriptor(LeicaType5MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Leica Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
