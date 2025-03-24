/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.png

import std.collection.*

import metadata_extractor4cj.metadata.Directory
import metadata_extractor4cj.metadata.TagDescriptor

public class PngChromaticitiesDirectory <: Directory {

    private static let _class_Name = "PngChromaticitiesDirectory"

    public static let TAG_WHITE_POINT_X: Int32 = 1
    public static let TAG_WHITE_POINT_Y: Int32 = 2
    public static let TAG_RED_X: Int32 = 3
    public static let TAG_RED_Y: Int32 = 4
    public static let TAG_GREEN_X: Int32 = 5
    public static let TAG_GREEN_Y: Int32 = 6
    public static let TAG_BLUE_X: Int32 = 7
    public static let TAG_BLUE_Y: Int32 = 8

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>([ 
        (TAG_WHITE_POINT_X, "White Point X"),
        (TAG_WHITE_POINT_Y, "White Point Y"),
        (TAG_RED_X, "Red X"),
        (TAG_RED_Y, "Red Y"),
        (TAG_GREEN_X, "Green X"),
        (TAG_GREEN_Y, "Green Y"),
        (TAG_BLUE_X, "Blue X"),
        (TAG_BLUE_Y, "Blue Y")
    ])


    public init() {
        super()
        this.setDescriptor(TagDescriptor<PngChromaticitiesDirectory>(this))
    }

    public override func getName(): String {
        return "PNG Chromaticities"
    }

    public override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}