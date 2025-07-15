/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


public class QuickTimeMusicDirectory <: QuickTimeDirectory {

    private static let _class_Name = "QuickTimeMusicDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public init() {
        super()
        this.setDescriptor(QuickTimeMusicDescriptor(this))
    }

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        QuickTimeMediaDirectory.addQuickTimeMediaTags(_tagNameMap)
    }

    public override func getName(): String {
        return "QuickTime Music"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
