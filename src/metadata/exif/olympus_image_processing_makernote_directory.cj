/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusImageProcessingMakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusImageProcessingMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public static let TagImageProcessingVersion: Int32 = 0x0000

    public static let TagWbRbLevels: Int32 = 0x0100

    public static let TagWbRbLevels3000K: Int32 = 0x0102

    public static let TagWbRbLevels3300K: Int32 = 0x0103

    public static let TagWbRbLevels3600K: Int32 = 0x0104

    public static let TagWbRbLevels3900K: Int32 = 0x0105

    public static let TagWbRbLevels4000K: Int32 = 0x0106

    public static let TagWbRbLevels4300K: Int32 = 0x0107

    public static let TagWbRbLevels4500K: Int32 = 0x0108

    public static let TagWbRbLevels4800K: Int32 = 0x0109

    public static let TagWbRbLevels5300K: Int32 = 0x010a

    public static let TagWbRbLevels6000K: Int32 = 0x010b

    public static let TagWbRbLevels6600K: Int32 = 0x010c

    public static let TagWbRbLevels7500K: Int32 = 0x010d

    public static let TagWbRbLevelsCwB1: Int32 = 0x010e

    public static let TagWbRbLevelsCwB2: Int32 = 0x010f

    public static let TagWbRbLevelsCwB3: Int32 = 0x0110

    public static let TagWbRbLevelsCwB4: Int32 = 0x0111

    public static let TagWbGLevel3000K: Int32 = 0x0113

    public static let TagWbGLevel3300K: Int32 = 0x0114

    public static let TagWbGLevel3600K: Int32 = 0x0115

    public static let TagWbGLevel3900K: Int32 = 0x0116

    public static let TagWbGLevel4000K: Int32 = 0x0117

    public static let TagWbGLevel4300K: Int32 = 0x0118

    public static let TagWbGLevel4500K: Int32 = 0x0119

    public static let TagWbGLevel4800K: Int32 = 0x011a

    public static let TagWbGLevel5300K: Int32 = 0x011b

    public static let TagWbGLevel6000K: Int32 = 0x011c

    public static let TagWbGLevel6600K: Int32 = 0x011d

    public static let TagWbGLevel7500K: Int32 = 0x011e

    public static let TagWbGLevel: Int32 = 0x011f

    public static let TagColorMatrix: Int32 = 0x0200

    public static let TagEnhancer: Int32 = 0x0300

    public static let TagEnhancerValues: Int32 = 0x0301

    public static let TagCoringFilter: Int32 = 0x0310

    public static let TagCoringValues: Int32 = 0x0311

    public static let TagBlackLevel2: Int32 = 0x0600

    public static let TagGainBase: Int32 = 0x0610

    public static let TagValidBits: Int32 = 0x0611

    public static let TagCropLeft: Int32 = 0x0612

    public static let TagCropTop: Int32 = 0x0613

    public static let TagCropWidth: Int32 = 0x0614

    public static let TagCropHeight: Int32 = 0x0615

    public static let TagUnknownBlock1: Int32 = 0x0635

    public static let TagUnknownBlock2: Int32 = 0x0636

    public static let TagSensorCalibration: Int32 = 0x0805

    public static let TagNoiseReduction2: Int32 = 0x1010

    public static let TagDistortionCorrection2: Int32 = 0x1011

    public static let TagShadingCompensation2: Int32 = 0x1012

    public static let TagMultipleExposureMode: Int32 = 0x101c

    public static let TagUnknownBlock3: Int32 = 0x1103

    public static let TagUnknownBlock4: Int32 = 0x1104

    public static let TagAspectRatio: Int32 = 0x1112

    public static let TagAspectFrame: Int32 = 0x1113

    public static let TagFacesDetected: Int32 = 0x1200

    public static let TagFaceDetectArea: Int32 = 0x1201

    public static let TagMaxFaces: Int32 = 0x1202

    public static let TagFaceDetectFrameSize: Int32 = 0x1203

    public static let TagFaceDetectFrameCrop: Int32 = 0x1207

    public static let TagCameraTemperature: Int32 = 0x1306

    public static let TagKeystoneCompensation: Int32 = 0x1900

    public static let TagKeystoneDirection: Int32 = 0x1901

    public static let TagKeystoneValue: Int32 = 0x1906

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagImageProcessingVersion, "Image Processing Version")
        _tagNameMap.add(TagWbRbLevels, "WB RB Levels")
        _tagNameMap.add(TagWbRbLevels3000K, "WB RB Levels 3000K")
        _tagNameMap.add(TagWbRbLevels3300K, "WB RB Levels 3300K")
        _tagNameMap.add(TagWbRbLevels3600K, "WB RB Levels 3600K")
        _tagNameMap.add(TagWbRbLevels3900K, "WB RB Levels 3900K")
        _tagNameMap.add(TagWbRbLevels4000K, "WB RB Levels 4000K")
        _tagNameMap.add(TagWbRbLevels4300K, "WB RB Levels 4300K")
        _tagNameMap.add(TagWbRbLevels4500K, "WB RB Levels 4500K")
        _tagNameMap.add(TagWbRbLevels4800K, "WB RB Levels 4800K")
        _tagNameMap.add(TagWbRbLevels5300K, "WB RB Levels 5300K")
        _tagNameMap.add(TagWbRbLevels6000K, "WB RB Levels 6000K")
        _tagNameMap.add(TagWbRbLevels6600K, "WB RB Levels 6600K")
        _tagNameMap.add(TagWbRbLevels7500K, "WB RB Levels 7500K")
        _tagNameMap.add(TagWbRbLevelsCwB1, "WB RB Levels CWB1")
        _tagNameMap.add(TagWbRbLevelsCwB2, "WB RB Levels CWB2")
        _tagNameMap.add(TagWbRbLevelsCwB3, "WB RB Levels CWB3")
        _tagNameMap.add(TagWbRbLevelsCwB4, "WB RB Levels CWB4")
        _tagNameMap.add(TagWbGLevel3000K, "WB G Level 3000K")
        _tagNameMap.add(TagWbGLevel3300K, "WB G Level 3300K")
        _tagNameMap.add(TagWbGLevel3600K, "WB G Level 3600K")
        _tagNameMap.add(TagWbGLevel3900K, "WB G Level 3900K")
        _tagNameMap.add(TagWbGLevel4000K, "WB G Level 4000K")
        _tagNameMap.add(TagWbGLevel4300K, "WB G Level 4300K")
        _tagNameMap.add(TagWbGLevel4500K, "WB G Level 4500K")
        _tagNameMap.add(TagWbGLevel4800K, "WB G Level 4800K")
        _tagNameMap.add(TagWbGLevel5300K, "WB G Level 5300K")
        _tagNameMap.add(TagWbGLevel6000K, "WB G Level 6000K")
        _tagNameMap.add(TagWbGLevel6600K, "WB G Level 6600K")
        _tagNameMap.add(TagWbGLevel7500K, "WB G Level 7500K")
        _tagNameMap.add(TagWbGLevel, "WB G Level")
        _tagNameMap.add(TagColorMatrix, "Color Matrix")
        _tagNameMap.add(TagEnhancer, "Enhancer")
        _tagNameMap.add(TagEnhancerValues, "Enhancer Values")
        _tagNameMap.add(TagCoringFilter, "Coring Filter")
        _tagNameMap.add(TagCoringValues, "Coring Values")
        _tagNameMap.add(TagBlackLevel2, "Black Level 2")
        _tagNameMap.add(TagGainBase, "Gain Base")
        _tagNameMap.add(TagValidBits, "Valid Bits")
        _tagNameMap.add(TagCropLeft, "Crop Left")
        _tagNameMap.add(TagCropTop, "Crop Top")
        _tagNameMap.add(TagCropWidth, "Crop Width")
        _tagNameMap.add(TagCropHeight, "Crop Height")
        _tagNameMap.add(TagUnknownBlock1, "Unknown Block 1")
        _tagNameMap.add(TagUnknownBlock2, "Unknown Block 2")
        _tagNameMap.add(TagSensorCalibration, "Sensor Calibration")
        _tagNameMap.add(TagNoiseReduction2, "Noise Reduction 2")
        _tagNameMap.add(TagDistortionCorrection2, "Distortion Correction 2")
        _tagNameMap.add(TagShadingCompensation2, "Shading Compensation 2")
        _tagNameMap.add(TagMultipleExposureMode, "Multiple Exposure Mode")
        _tagNameMap.add(TagUnknownBlock3, "Unknown Block 3")
        _tagNameMap.add(TagUnknownBlock4, "Unknown Block 4")
        _tagNameMap.add(TagAspectRatio, "Aspect Ratio")
        _tagNameMap.add(TagAspectFrame, "Aspect Frame")
        _tagNameMap.add(TagFacesDetected, "Faces Detected")
        _tagNameMap.add(TagFaceDetectArea, "Face Detect Area")
        _tagNameMap.add(TagMaxFaces, "Max Faces")
        _tagNameMap.add(TagFaceDetectFrameSize, "Face Detect Frame Size")
        _tagNameMap.add(TagFaceDetectFrameCrop, "Face Detect Frame Crop")
        _tagNameMap.add(TagCameraTemperature, "Camera Temperature")
        _tagNameMap.add(TagKeystoneCompensation, "Keystone Compensation")
        _tagNameMap.add(TagKeystoneDirection, "Keystone Direction")
        _tagNameMap.add(TagKeystoneValue, "Keystone Value")
    }

    public init() {
        super()
        this.setDescriptor(OlympusImageProcessingMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Image Processing"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
