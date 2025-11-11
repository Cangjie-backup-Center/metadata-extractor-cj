/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.eps


public class EpsDirectory <: Directory {

    private static let _class_Name = "EpsDirectory"

    public override func getClassName():String {
        return _class_Name
    }

    public static let TAG_DSC_VERSION : Int32 = 1

    public static let TAG_AUTHOR : Int32 = 2

    public static let TAG_BOUNDING_BOX : Int32 = 3

    public static let TAG_COPYRIGHT : Int32 = 4

    public static let TAG_CREATION_DATE : Int32 = 5

    public static let TAG_CREATOR : Int32 = 6

    public static let TAG_FOR : Int32 = 7

    public static let TAG_IMAGE_DATA : Int32 = 8

    public static let TAG_KEYWORDS : Int32 = 9

    public static let TAG_MODIFY_DATE : Int32 = 10

    public static let TAG_PAGES : Int32 = 11

    public static let TAG_ROUTING : Int32 = 12

    public static let TAG_SUBJECT : Int32 = 13

    public static let TAG_TITLE : Int32 = 14

    public static let TAG_VERSION : Int32 = 15

    public static let TAG_DOCUMENT_DATA : Int32 = 16

    public static let TAG_EMULATION : Int32 = 17

    public static let TAG_EXTENSIONS : Int32 = 18

    public static let TAG_LANGUAGE_LEVEL : Int32 = 19

    public static let TAG_ORIENTATION : Int32 = 20

    public static let TAG_PAGE_ORDER : Int32 = 21

    public static let TAG_OPERATOR_INTERNVENTION : Int32 = 22

    public static let TAG_OPERATOR_MESSAGE : Int32 = 23

    public static let TAG_PROOF_MODE : Int32 = 24

    public static let TAG_REQUIREMENTS : Int32 = 25

    public static let TAG_VM_LOCATION : Int32 = 26

    public static let TAG_VM_USAGE : Int32 = 27

    public static let TAG_IMAGE_WIDTH : Int32 = 28

    public static let TAG_IMAGE_HEIGHT : Int32 = 29

    public static let TAG_COLOR_TYPE : Int32 = 30

    public static let TAG_RAM_SIZE : Int32 = 31

    public static let TAG_TIFF_PREVIEW_SIZE : Int32 = 32

    public static let TAG_TIFF_PREVIEW_OFFSET : Int32 = 33

    public static let TAG_WMF_PREVIEW_SIZE : Int32 = 34

    public static let TAG_WMF_PREVIEW_OFFSET : Int32 = 35

    public static let TAG_CONTINUE_LINE : Int32 = 36

    public static let _tagNameMap:HashMap<Int32, String> = HashMap<Int32, String>()

    public static let _tagIntegerMap:HashMap<String, Int32> = HashMap<String, Int32>()

    static init(){
        _tagIntegerMap.add("%!PS-Adobe-", TAG_DSC_VERSION)
        _tagIntegerMap.add("%%Author", TAG_AUTHOR)
        _tagIntegerMap.add("%%BoundingBox", TAG_BOUNDING_BOX)
        _tagIntegerMap.add("%%Copyright", TAG_COPYRIGHT)
        _tagIntegerMap.add("%%CreationDate", TAG_CREATION_DATE)
        _tagIntegerMap.add("%%Creator", TAG_CREATOR)
        _tagIntegerMap.add("%%For", TAG_FOR)
        _tagIntegerMap.add("%ImageData", TAG_IMAGE_DATA)
        _tagIntegerMap.add("%%Keywords", TAG_KEYWORDS)
        _tagIntegerMap.add("%%ModDate", TAG_MODIFY_DATE)
        _tagIntegerMap.add("%%Pages", TAG_PAGES)
        _tagIntegerMap.add("%%Routing", TAG_ROUTING)
        _tagIntegerMap.add("%%Subject", TAG_SUBJECT)
        _tagIntegerMap.add("%%Title", TAG_TITLE)
        _tagIntegerMap.add("%%Version", TAG_VERSION)
        _tagIntegerMap.add("%%DocumentData", TAG_DOCUMENT_DATA)
        _tagIntegerMap.add("%%Emulation", TAG_EMULATION)
        _tagIntegerMap.add("%%Extensions", TAG_EXTENSIONS)
        _tagIntegerMap.add("%%LanguageLevel", TAG_LANGUAGE_LEVEL)
        _tagIntegerMap.add("%%Orientation", TAG_ORIENTATION)
        _tagIntegerMap.add("%%PageOrder", TAG_PAGE_ORDER)
        _tagIntegerMap.add("%%OperatorIntervention", TAG_OPERATOR_INTERNVENTION)
        _tagIntegerMap.add("%%OperatorMessage", TAG_OPERATOR_MESSAGE)
        _tagIntegerMap.add("%%ProofMode", TAG_PROOF_MODE)
        _tagIntegerMap.add("%%Requirements", TAG_REQUIREMENTS)
        _tagIntegerMap.add("%%VMlocation", TAG_VM_LOCATION)
        _tagIntegerMap.add("%%VMusage", TAG_VM_USAGE)
        _tagIntegerMap.add("Image Width", TAG_IMAGE_WIDTH)
        _tagIntegerMap.add("Image Height", TAG_IMAGE_HEIGHT)
        _tagIntegerMap.add("Color Type", TAG_COLOR_TYPE)
        _tagIntegerMap.add("Ram Size", TAG_RAM_SIZE)
        _tagIntegerMap.add("TIFFPreview", TAG_TIFF_PREVIEW_SIZE)
        _tagIntegerMap.add("TIFFPreviewOffset", TAG_TIFF_PREVIEW_OFFSET)
        _tagIntegerMap.add("WMFPreview", TAG_WMF_PREVIEW_SIZE)
        _tagIntegerMap.add("WMFPreviewOffset", TAG_WMF_PREVIEW_OFFSET)
        _tagIntegerMap.add("%%+", TAG_CONTINUE_LINE)
        _tagNameMap.add(TAG_CONTINUE_LINE, "Line Continuation")
        _tagNameMap.add(TAG_BOUNDING_BOX, "Bounding Box")
        _tagNameMap.add(TAG_COPYRIGHT, "Copyright")
        _tagNameMap.add(TAG_DOCUMENT_DATA, "Document Data")
        _tagNameMap.add(TAG_EMULATION, "Emulation")
        _tagNameMap.add(TAG_EXTENSIONS, "Extensions")
        _tagNameMap.add(TAG_LANGUAGE_LEVEL, "Language Level")
        _tagNameMap.add(TAG_ORIENTATION, "Orientation")
        _tagNameMap.add(TAG_PAGE_ORDER, "Page Order")
        _tagNameMap.add(TAG_VERSION, "Version")
        _tagNameMap.add(TAG_IMAGE_DATA, "Image Data")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_COLOR_TYPE, "Color Type")
        _tagNameMap.add(TAG_RAM_SIZE, "Ram Size")
        _tagNameMap.add(TAG_CREATOR, "Creator")
        _tagNameMap.add(TAG_CREATION_DATE, "Creation Date")
        _tagNameMap.add(TAG_FOR, "For")
        _tagNameMap.add(TAG_REQUIREMENTS, "Requirements")
        _tagNameMap.add(TAG_ROUTING, "Routing")
        _tagNameMap.add(TAG_TITLE, "Title")
        _tagNameMap.add(TAG_DSC_VERSION, "DSC Version")
        _tagNameMap.add(TAG_PAGES, "Pages")
        _tagNameMap.add(TAG_OPERATOR_INTERNVENTION, "Operator Intervention")
        _tagNameMap.add(TAG_OPERATOR_MESSAGE, "Operator Message")
        _tagNameMap.add(TAG_PROOF_MODE, "Proof Mode")
        _tagNameMap.add(TAG_VM_LOCATION, "VM Location")
        _tagNameMap.add(TAG_VM_USAGE, "VM Usage")
        _tagNameMap.add(TAG_AUTHOR, "Author")
        _tagNameMap.add(TAG_KEYWORDS, "Keywords")
        _tagNameMap.add(TAG_MODIFY_DATE, "Modify Date")
        _tagNameMap.add(TAG_SUBJECT, "Subject")
        _tagNameMap.add(TAG_TIFF_PREVIEW_SIZE, "TIFF Preview Size")
        _tagNameMap.add(TAG_TIFF_PREVIEW_OFFSET, "TIFF Preview Offset")
        _tagNameMap.add(TAG_WMF_PREVIEW_SIZE, "WMF Preview Size")
        _tagNameMap.add(TAG_WMF_PREVIEW_OFFSET, "WMF Preview Offset")
    }

    public init() {
        super()
        this.setDescriptor(EpsDescriptor(this))
    }

    public override func getName(): String {
        return "EPS"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
