/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusFocusInfoMakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusFocusInfoMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public static let TagFocusInfoVersion : Int32 = 0x0000

    public static let TagAutoFocus : Int32 = 0x0209

    public static let TagSceneDetect : Int32 = 0x0210

    public static let TagSceneArea : Int32 = 0x0211

    public static let TagSceneDetectData : Int32 = 0x0212

    public static let TagZoomStepCount : Int32 = 0x0300

    public static let TagFocusStepCount : Int32 = 0x0301

    public static let TagFocusStepInfinity : Int32 = 0x0303

    public static let TagFocusStepNear : Int32 = 0x0304

    public static let TagFocusDistance : Int32 = 0x0305

    public static let TagAfPoint : Int32 = 0x0308

    public static let TagAfInfo : Int32 = 0x0328

    public static let TagExternalFlash : Int32 = 0x1201

    public static let TagExternalFlashGuideNumber : Int32 = 0x1203

    public static let TagExternalFlashBounce : Int32 = 0x1204

    public static let TagExternalFlashZoom : Int32 = 0x1205

    public static let TagInternalFlash : Int32 = 0x1208

    public static let TagManualFlash : Int32 = 0x1209

    public static let TagMacroLed : Int32 = 0x120A

    public static let TagSensorTemperature : Int32 = 0x1500

    public static let TagImageStabilization : Int32 = 0x1600

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagFocusInfoVersion, "Focus Info Version")
        _tagNameMap.add(TagAutoFocus, "Auto Focus")
        _tagNameMap.add(TagSceneDetect, "Scene Detect")
        _tagNameMap.add(TagSceneArea, "Scene Area")
        _tagNameMap.add(TagSceneDetectData, "Scene Detect Data")
        _tagNameMap.add(TagZoomStepCount, "Zoom Step Count")
        _tagNameMap.add(TagFocusStepCount, "Focus Step Count")
        _tagNameMap.add(TagFocusStepInfinity, "Focus Step Infinity")
        _tagNameMap.add(TagFocusStepNear, "Focus Step Near")
        _tagNameMap.add(TagFocusDistance, "Focus Distance")
        _tagNameMap.add(TagAfPoint, "AF Point")
        _tagNameMap.add(TagAfInfo, "AF Info")
        _tagNameMap.add(TagExternalFlash, "External Flash")
        _tagNameMap.add(TagExternalFlashGuideNumber, "External Flash Guide Number")
        _tagNameMap.add(TagExternalFlashBounce, "External Flash Bounce")
        _tagNameMap.add(TagExternalFlashZoom, "External Flash Zoom")
        _tagNameMap.add(TagInternalFlash, "Internal Flash")
        _tagNameMap.add(TagManualFlash, "Manual Flash")
        _tagNameMap.add(TagMacroLed, "Macro LED")
        _tagNameMap.add(TagSensorTemperature, "Sensor Temperature")
        _tagNameMap.add(TagImageStabilization, "Image Stabilization")
    }

    public init() {
        super()
        this.setDescriptor(OlympusFocusInfoMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Focus Info"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
