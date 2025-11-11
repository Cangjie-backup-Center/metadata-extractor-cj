/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.jpeg
import std.collection.*
import metadata_extractor4cj.metadata.*

public class JpegDirectory <: Directory {

    private static let _class_Name = "JpegDirectory"

    public static let TAG_COMPRESSION_TYPE:Int32 = -3

    public static let TAG_DATA_PRECISION:Int32 = 0

    public static let TAG_IMAGE_HEIGHT:Int32 = 1

    public static let TAG_IMAGE_WIDTH:Int32 = 3

    public static let TAG_NUMBER_OF_COMPONENTS:Int32 = 5

    public static let TAG_COMPONENT_DATA_1:Int32 = 6

    public static let TAG_COMPONENT_DATA_2:Int32 = 7

    public static let TAG_COMPONENT_DATA_3:Int32 = 8

    public static let TAG_COMPONENT_DATA_4:Int32 = 9

    public static let _tagNameMap:HashMap<Int32, String> = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TAG_COMPRESSION_TYPE, "Compression Type")
        _tagNameMap.add(TAG_DATA_PRECISION, "Data Precision")
        _tagNameMap.add(TAG_IMAGE_WIDTH, "Image Width")
        _tagNameMap.add(TAG_IMAGE_HEIGHT, "Image Height")
        _tagNameMap.add(TAG_NUMBER_OF_COMPONENTS, "Number of Components")
        _tagNameMap.add(TAG_COMPONENT_DATA_1, "Component 1")
        _tagNameMap.add(TAG_COMPONENT_DATA_2, "Component 2")
        _tagNameMap.add(TAG_COMPONENT_DATA_3, "Component 3")
        _tagNameMap.add(TAG_COMPONENT_DATA_4, "Component 4")
    }

    public init() {
        super()
        this.setDescriptor<JpegDirectory>(JpegDescriptor(this))
    }

    public override func getName(): String {
        return "JPEG"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public func getComponent(componentNumber: Int32): ?JpegComponent {
        let tagType = JpegDirectory.TAG_COMPONENT_DATA_1 + componentNumber
        let obj = getObject(tagType)
        if(obj is Unit){
            return None
        }
        return (obj as JpegComponent)
    }

    public func getImageWidth(): ?Int32 {
        return getInt(JpegDirectory.TAG_IMAGE_WIDTH)
    }

    public func getImageHeight(): ?Int32 {
        return getInt(JpegDirectory.TAG_IMAGE_HEIGHT)
    }

    public func getNumberOfComponents(): ?Int32 {
        return getInt(JpegDirectory.TAG_NUMBER_OF_COMPONENTS)
    }

    public override func getClassName():String {
        return _class_Name
    }
}
