/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.gif


public class GifControlDirectory <: Directory {

    private static let _class_Name = "GifControlDirectory"

    public static let TAG_DELAY: Int32 = 1

    public static let TAG_DISPOSAL_METHOD: Int32 = 2

    public static let TAG_USER_INPUT_FLAG: Int32 = 3

    public static let TAG_TRANSPARENT_COLOR_FLAG: Int32 = 4

    public static let TAG_TRANSPARENT_COLOR_INDEX: Int32 = 5

    private static let _tagNameMap = HashMap<Int32, String>()

    static init () {
        _tagNameMap.add(TAG_DELAY, "Delay")
        _tagNameMap.add(TAG_DISPOSAL_METHOD, "Disposal Method")
        _tagNameMap.add(TAG_USER_INPUT_FLAG, "User Input Flag")
        _tagNameMap.add(TAG_TRANSPARENT_COLOR_FLAG, "Transparent Color Flag")
        _tagNameMap.add(TAG_TRANSPARENT_COLOR_INDEX, "Transparent Color Index")
    }

    public init() {
        super()
        this.setDescriptor(GifControlDescriptor(this))
    }

    public override func getName(): String {
        return "GIF Control"
    }

    public func getDisposalMethod(): ?DisposalMethod {
        return getObject(TAG_DISPOSAL_METHOD) as DisposalMethod
    }

    public func isTransparent(): Bool {
        if(let Some(transparent) <- getBooleanObject(TAG_TRANSPARENT_COLOR_FLAG)){
            return transparent
        }
        return  false
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}


