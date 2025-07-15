/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public class SamsungType2MakernoteDirectory <: Directory {
    private static let _class_Name = "SamsungType2MakernoteDirectory"

    public static let TagMakerNoteVersion: Int32 = 0x001

    public static let TagDeviceType: Int32 = 0x0002

    public static let TagSamsungModelId: Int32 = 0x0003

    public static let TagOrientationInfo: Int32 = 0x0011

    public static let TagSmartAlbumColor: Int32 = 0x0020

    public static let TagPictureWizard: Int32 = 0x0021

    public static let TagLocalLocationName: Int32 = 0x0030

    public static let TagPreviewIfd: Int32 = 0x0035

    public static let TagRawDataByteOrder: Int32 = 0x0040

    public static let TagWhiteBalanceSetup: Int32 = 0x0041

    public static let TagCameraTemperature: Int32 = 0x0043

    public static let TagRawDataCFAPattern: Int32 = 0x0050

    public static let TagFaceDetect: Int32 = 0x0100

    public static let TagFaceRecognition: Int32 = 0x0120

    public static let TagFaceName: Int32 = 0x0123

    public static let TagFirmwareName: Int32 = 0xa001

    public static let TagSerialNumber: Int32 = 0xa002

    public static let TagLensType: Int32 = 0xa003

    public static let TagLensFirmware: Int32 = 0xa004

    public static let TagInternalLensSerialNumber: Int32 = 0xa005

    public static let TagSensorAreas: Int32 = 0xa010

    public static let TagColorSpace: Int32 = 0xa011

    public static let TagSmartRange: Int32 = 0xa012

    public static let TagExposureCompensation: Int32 = 0xa013

    public static let TagISO: Int32 = 0xa014

    public static let TagExposureTime: Int32 = 0xa018

    public static let TagFNumber: Int32 = 0xa019

    public static let TagFocalLengthIn35mmFormat: Int32 = 0xa01a

    public static let TagEncryptionKey: Int32 = 0xa020

    private static let _tagNameMap: HashMap<Int32, String> = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TagMakerNoteVersion, "Maker Note Version")
        _tagNameMap.add(TagDeviceType, "Device Type")
        _tagNameMap.add(TagSamsungModelId, "Model Id")
        _tagNameMap.add(TagOrientationInfo, "Orientation Info")
        _tagNameMap.add(TagSmartAlbumColor, "Smart Album Color")
        _tagNameMap.add(TagPictureWizard, "Picture Wizard")
        _tagNameMap.add(TagLocalLocationName, "Local Location Name")
        _tagNameMap.add(TagPreviewIfd, "Preview IFD")
        _tagNameMap.add(TagRawDataByteOrder, "Raw Data Byte Order")
        _tagNameMap.add(TagWhiteBalanceSetup, "White Balance Setup")
        _tagNameMap.add(TagCameraTemperature, "Camera Temperature")
        _tagNameMap.add(TagRawDataCFAPattern, "Raw Data CFA Pattern")
        _tagNameMap.add(TagFaceDetect, "Face Detect")
        _tagNameMap.add(TagFaceRecognition, "Face Recognition")
        _tagNameMap.add(TagFaceName, "Face Name")
        _tagNameMap.add(TagFirmwareName, "Firmware Name")
        _tagNameMap.add(TagSerialNumber, "Serial Number")
        _tagNameMap.add(TagLensType, "Lens Type")
        _tagNameMap.add(TagLensFirmware, "Lens Firmware")
        _tagNameMap.add(TagInternalLensSerialNumber, "Internal Lens Serial Number")
        _tagNameMap.add(TagSensorAreas, "Sensor Areas")
        _tagNameMap.add(TagColorSpace, "Color Space")
        _tagNameMap.add(TagSmartRange, "Smart Range")
        _tagNameMap.add(TagExposureCompensation, "Exposure Compensation")
        _tagNameMap.add(TagISO, "ISO")
        _tagNameMap.add(TagExposureTime, "Exposure Time")
        _tagNameMap.add(TagFNumber, "F-Number")
        _tagNameMap.add(TagFocalLengthIn35mmFormat, "Focal Length in 35mm Format")
        _tagNameMap.add(TagEncryptionKey, "Encryption Key")
    }

    public init() {
        super()
        this.setDescriptor(SamsungType2MakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Samsung Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName(): String {
        return _class_Name
    }
}
