/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class SonyTag9050bDirectory <: SonyEncodedDataDirectoryBase {

    private static let _class_Name = "SonyTag9050bDirectory"

    public static let TAG_SHUTTER: Int32 = 0x0026

    public static let TAG_FLASH_STATUS: Int32 = 0x0039

    public static let TAG_SHUTTER_COUNT: Int32 = 0x003a

    public static let TAG_SONY_EXPOSURE_TIME: Int32 = 0x0046

    public static let TAG_SONY_F_NUMBER: Int32 = 0x0048

    public static let TAG_RELEASE_MODE_2: Int32 = 0x006d

    public static let TAG_INTERNAL_SERIAL_NUMBER: Int32 = 0x0088

    public static let TAG_LENS_MOUNT: Int32 = 0x0105

    public static let TAG_LENS_FORMAT: Int32 = 0x0106

    public static let TAG_LENS_TYPE_2: Int32 = 0x0107

    public static let TAG_DISTORTION_CORR_PARAMS_PRESENT: Int32 = 0x010b

    public static let TAG_APS_C_SIZE_CAPTURE: Int32 = 0x0114

    public static let TAG_LENS_SPEC_FEATURES: Int32 = 0x0116

    public static let TAG_SHUTTER_COUNT_3: Int32 = 0x019f

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_SHUTTER, "Shutter")
        _tagNameMap.add(TAG_FLASH_STATUS, "Flash Status")
        _tagNameMap.add(TAG_SHUTTER_COUNT, "Shutter Count")
        _tagNameMap.add(TAG_SONY_EXPOSURE_TIME, "Sony Exposure Time")
        _tagNameMap.add(TAG_SONY_F_NUMBER, "Sony F Number")
        _tagNameMap.add(TAG_RELEASE_MODE_2, "Release Mode 2")
        _tagNameMap.add(TAG_INTERNAL_SERIAL_NUMBER, "Internal Serial Number")
        _tagNameMap.add(TAG_LENS_MOUNT, "Lens Mount")
        _tagNameMap.add(TAG_LENS_FORMAT, "Lens Format")
        _tagNameMap.add(TAG_LENS_TYPE_2, "Lens Type 2")
        _tagNameMap.add(TAG_DISTORTION_CORR_PARAMS_PRESENT, "Distortion Corr Params Present")
        _tagNameMap.add(TAG_APS_C_SIZE_CAPTURE, "APS-C Size Capture")
        _tagNameMap.add(TAG_LENS_SPEC_FEATURES, "Lens Spec Features")
        _tagNameMap.add(TAG_SHUTTER_COUNT_3, "Shutter Count 3")
    }

    public init() {
        super()
        this.setDescriptor(SonyTag9050bDescriptor(this))
    }

    public override func getName(): String {
        return "Sony 9050B"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }

    public static func read(bytes: Array<UInt8>): SonyTag9050bDirectory {
        let dir = SonyTag9050bDirectory()
        try {
            decipherInPlace(bytes)
            let reader = ByteArrayReader(bytes)
            reader.setMotorolaByteOrder(false)
            var offset = TAG_SHUTTER
            let shutter0 = reader.getUInt16(offset)
            let shutter1 = reader.getUInt16(offset + 2)
            let shutter2 = reader.getUInt16(offset + 4)
            dir.setIntArray(TAG_SHUTTER, [shutter0, shutter1, shutter2])

            offset = TAG_FLASH_STATUS
            let flashStatus = reader.getUInt8(offset)
            dir.setInt(TAG_FLASH_STATUS, Int32(flashStatus))

            offset = TAG_SHUTTER_COUNT
            let shutterCount = reader.getUInt32(offset)
            dir.setLong(TAG_SHUTTER_COUNT, shutterCount)

            offset = TAG_SONY_EXPOSURE_TIME
            let expTime = reader.getUInt16(offset)
            let expTimeFlt = pow(2.0, Float32(16 - (expTime / 256)))
            dir.setFloat(TAG_SONY_EXPOSURE_TIME, expTimeFlt)

            offset = TAG_SONY_F_NUMBER
            let fNumber = reader.getUInt16(offset)
            dir.setInt(TAG_SONY_F_NUMBER, fNumber)

            offset = TAG_INTERNAL_SERIAL_NUMBER
            let serialNum0 = Int32(reader.getUInt8(offset))
            let serialNum1 = Int32(reader.getUInt8(offset + 1))
            let serialNum2 = Int32(reader.getUInt8(offset + 2))
            let serialNum3 = Int32(reader.getUInt8(offset + 3))
            let serialNum4 = Int32(reader.getUInt8(offset + 4))
            let serialNum5 = Int32(reader.getUInt8(offset + 5))
            let serialNumber: Array<Int32> = [serialNum0, serialNum1, serialNum2, serialNum3, serialNum4, serialNum5]
            dir.setIntArray(TAG_INTERNAL_SERIAL_NUMBER, serialNumber)

            offset = TAG_LENS_MOUNT
            let lensMount = reader.getUInt8(offset)
            dir.setInt(TAG_LENS_MOUNT, Int32(lensMount))

            offset = TAG_LENS_FORMAT
            let lensFormat = reader.getUInt8(offset)
            dir.setInt(TAG_LENS_FORMAT, Int32(lensFormat))

            offset = TAG_LENS_TYPE_2
            let lensType2 = reader.getUInt16(offset)
            dir.setInt(TAG_LENS_TYPE_2, lensType2)

            offset = TAG_DISTORTION_CORR_PARAMS_PRESENT
            let distortCorrParamsPresent = reader.getUInt8(offset)
            dir.setInt(TAG_DISTORTION_CORR_PARAMS_PRESENT, Int32(distortCorrParamsPresent))

            offset = TAG_APS_C_SIZE_CAPTURE
            let apsCSizeCapture = reader.getUInt8(offset)
            dir.setInt(TAG_APS_C_SIZE_CAPTURE, Int32(apsCSizeCapture))

            offset = TAG_LENS_SPEC_FEATURES
            let lensSpecFeatures = reader.getBytes(offset, 2)
            dir.setByteArray(TAG_APS_C_SIZE_CAPTURE, lensSpecFeatures)
        } catch (e: IOException) {
            dir.addError(e.message)
        }
        return dir
    }
}
