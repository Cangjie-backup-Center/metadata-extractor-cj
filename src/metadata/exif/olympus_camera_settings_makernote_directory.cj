/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusCameraSettingsMakernoteDirectory <: Directory {

    private static let _class_Name = "OlympusCameraSettingsMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }

    public static let TagCameraSettingsVersion : Int32 = 0x0000

    public static let TagPreviewImageValid : Int32 = 0x0100

    public static let TagPreviewImageStart : Int32 = 0x0101

    public static let TagPreviewImageLength : Int32 = 0x0102

    public static let TagExposureMode : Int32 = 0x0200

    public static let TagAeLock : Int32 = 0x0201

    public static let TagMeteringMode : Int32 = 0x0202

    public static let TagExposureShift : Int32 = 0x0203

    public static let TagNdFilter : Int32 = 0x0204

    public static let TagMacroMode : Int32 = 0x0300

    public static let TagFocusMode : Int32 = 0x0301

    public static let TagFocusProcess : Int32 = 0x0302

    public static let TagAfSearch : Int32 = 0x0303

    public static let TagAfAreas : Int32 = 0x0304

    public static let TagAfPointSelected : Int32 = 0x0305

    public static let TagAfFineTune : Int32 = 0x0306

    public static let TagAfFineTuneAdj : Int32 = 0x0307

    public static let TagFlashMode : Int32 = 0x400

    public static let TagFlashExposureComp : Int32 = 0x401

    public static let TagFlashRemoteControl : Int32 = 0x403

    public static let TagFlashControlMode : Int32 = 0x404

    public static let TagFlashIntensity : Int32 = 0x405

    public static let TagManualFlashStrength : Int32 = 0x406

    public static let TagWhiteBalance2 : Int32 = 0x500

    public static let TagWhiteBalanceTemperature : Int32 = 0x501

    public static let TagWhiteBalanceBracket : Int32 = 0x502

    public static let TagCustomSaturation : Int32 = 0x503

    public static let TagModifiedSaturation : Int32 = 0x504

    public static let TagContrastSetting : Int32 = 0x505

    public static let TagSharpnessSetting : Int32 = 0x506

    public static let TagColorSpace : Int32 = 0x507

    public static let TagSceneMode : Int32 = 0x509

    public static let TagNoiseReduction : Int32 = 0x50a

    public static let TagDistortionCorrection : Int32 = 0x50b

    public static let TagShadingCompensation : Int32 = 0x50c

    public static let TagCompressionFactor : Int32 = 0x50d

    public static let TagGradation : Int32 = 0x50f

    public static let TagPictureMode : Int32 = 0x520

    public static let TagPictureModeSaturation : Int32 = 0x521

    public static let TagPictureModeHue : Int32 = 0x522

    public static let TagPictureModeContrast : Int32 = 0x523

    public static let TagPictureModeSharpness : Int32 = 0x524

    public static let TagPictureModeBWFilter : Int32 = 0x525

    public static let TagPictureModeTone : Int32 = 0x526

    public static let TagNoiseFilter : Int32 = 0x527

    public static let TagArtFilter : Int32 = 0x529

    public static let TagMagicFilter : Int32 = 0x52c

    public static let TagPictureModeEffect : Int32 = 0x52d

    public static let TagToneLevel : Int32 = 0x52e

    public static let TagArtFilterEffect : Int32 = 0x52f

    public static let TagColorCreatorEffect : Int32 = 0x532

    public static let TagDriveMode : Int32 = 0x600

    public static let TagPanoramaMode : Int32 = 0x601

    public static let TagImageQuality2 : Int32 = 0x603

    public static let TagImageStabilization : Int32 = 0x604

    public static let TagStackedImage : Int32 = 0x804

    public static let TagManometerPressure : Int32 = 0x900

    public static let TagManometerReading : Int32 = 0x901

    public static let TagExtendedWBDetect : Int32 = 0x902

    public static let TagRollAngle : Int32 = 0x903

    public static let TagPitchAngle : Int32 = 0x904

    public static let TagDateTimeUtc : Int32 = 0x908

    private static let _tagNameMap = HashMap<Int32, String>()

    static init(){
        _tagNameMap.add(TagCameraSettingsVersion, "Camera Settings Version")
        _tagNameMap.add(TagPreviewImageValid, "Preview Image Valid")
        _tagNameMap.add(TagPreviewImageStart, "Preview Image Start")
        _tagNameMap.add(TagPreviewImageLength, "Preview Image Length")
        _tagNameMap.add(TagExposureMode, "Exposure Mode")
        _tagNameMap.add(TagAeLock, "AE Lock")
        _tagNameMap.add(TagMeteringMode, "Metering Mode")
        _tagNameMap.add(TagExposureShift, "Exposure Shift")
        _tagNameMap.add(TagNdFilter, "ND Filter")
        _tagNameMap.add(TagMacroMode, "Macro Mode")
        _tagNameMap.add(TagFocusMode, "Focus Mode")
        _tagNameMap.add(TagFocusProcess, "Focus Process")
        _tagNameMap.add(TagAfSearch, "AF Search")
        _tagNameMap.add(TagAfAreas, "AF Areas")
        _tagNameMap.add(TagAfPointSelected, "AF Point Selected")
        _tagNameMap.add(TagAfFineTune, "AF Fine Tune")
        _tagNameMap.add(TagAfFineTuneAdj, "AF Fine Tune Adj")
        _tagNameMap.add(TagFlashMode, "Flash Mode")
        _tagNameMap.add(TagFlashExposureComp, "Flash Exposure Comp")
        _tagNameMap.add(TagFlashRemoteControl, "Flash Remote Control")
        _tagNameMap.add(TagFlashControlMode, "Flash Control Mode")
        _tagNameMap.add(TagFlashIntensity, "Flash Intensity")
        _tagNameMap.add(TagManualFlashStrength, "Manual Flash Strength")
        _tagNameMap.add(TagWhiteBalance2, "White Balance 2")
        _tagNameMap.add(TagWhiteBalanceTemperature, "White Balance Temperature")
        _tagNameMap.add(TagWhiteBalanceBracket, "White Balance Bracket")
        _tagNameMap.add(TagCustomSaturation, "Custom Saturation")
        _tagNameMap.add(TagModifiedSaturation, "Modified Saturation")
        _tagNameMap.add(TagContrastSetting, "Contrast Setting")
        _tagNameMap.add(TagSharpnessSetting, "Sharpness Setting")
        _tagNameMap.add(TagColorSpace, "Color Space")
        _tagNameMap.add(TagSceneMode, "Scene Mode")
        _tagNameMap.add(TagNoiseReduction, "Noise Reduction")
        _tagNameMap.add(TagDistortionCorrection, "Distortion Correction")
        _tagNameMap.add(TagShadingCompensation, "Shading Compensation")
        _tagNameMap.add(TagCompressionFactor, "Compression Factor")
        _tagNameMap.add(TagGradation, "Gradation")
        _tagNameMap.add(TagPictureMode, "Picture Mode")
        _tagNameMap.add(TagPictureModeSaturation, "Picture Mode Saturation")
        _tagNameMap.add(TagPictureModeHue, "Picture Mode Hue")
        _tagNameMap.add(TagPictureModeContrast, "Picture Mode Contrast")
        _tagNameMap.add(TagPictureModeSharpness, "Picture Mode Sharpness")
        _tagNameMap.add(TagPictureModeBWFilter, "Picture Mode BW Filter")
        _tagNameMap.add(TagPictureModeTone, "Picture Mode Tone")
        _tagNameMap.add(TagNoiseFilter, "Noise Filter")
        _tagNameMap.add(TagArtFilter, "Art Filter")
        _tagNameMap.add(TagMagicFilter, "Magic Filter")
        _tagNameMap.add(TagPictureModeEffect, "Picture Mode Effect")
        _tagNameMap.add(TagToneLevel, "Tone Level")
        _tagNameMap.add(TagArtFilterEffect, "Art Filter Effect")
        _tagNameMap.add(TagColorCreatorEffect, "Color Creator Effect")
        _tagNameMap.add(TagDriveMode, "Drive Mode")
        _tagNameMap.add(TagPanoramaMode, "Panorama Mode")
        _tagNameMap.add(TagImageQuality2, "Image Quality 2")
        _tagNameMap.add(TagImageStabilization, "Image Stabilization")
        _tagNameMap.add(TagStackedImage, "Stacked Image")
        _tagNameMap.add(TagManometerPressure, "Manometer Pressure")
        _tagNameMap.add(TagManometerReading, "Manometer Reading")
        _tagNameMap.add(TagExtendedWBDetect, "Extended WB Detect")
        _tagNameMap.add(TagRollAngle, "Roll Angle")
        _tagNameMap.add(TagPitchAngle, "Pitch Angle")
        _tagNameMap.add(TagDateTimeUtc, "Date Time UTC")
    }

    public init() {
        super()
        this.setDescriptor(OlympusCameraSettingsMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Camera Settings"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
