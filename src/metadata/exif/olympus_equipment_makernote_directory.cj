/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class OlympusEquipmentMakernoteDirectory <: Directory {
    
    private static let _class_Name = "OlympusEquipmentMakernoteDirectory"

    public func getClassName():String {
        return _class_Name
    }
    
    public static let TAG_EQUIPMENT_VERSION: Int32 = 0x0000

    public static let TAG_CAMERA_TYPE_2: Int32 = 0x0100

    public static let TAG_SERIAL_NUMBER: Int32 = 0x0101

    public static let TAG_INTERNAL_SERIAL_NUMBER: Int32 = 0x0102

    public static let TAG_FOCAL_PLANE_DIAGONAL: Int32 = 0x0103

    public static let TAG_BODY_FIRMWARE_VERSION: Int32 = 0x0104

    public static let TAG_LENS_TYPE: Int32 = 0x0201

    public static let TAG_LENS_SERIAL_NUMBER: Int32 = 0x0202

    public static let TAG_LENS_MODEL: Int32 = 0x0203

    public static let TAG_LENS_FIRMWARE_VERSION: Int32 = 0x0204

    public static let TAG_MAX_APERTURE_AT_MIN_FOCAL: Int32 = 0x0205

    public static let TAG_MAX_APERTURE_AT_MAX_FOCAL: Int32 = 0x0206

    public static let TAG_MIN_FOCAL_LENGTH: Int32 = 0x0207

    public static let TAG_MAX_FOCAL_LENGTH: Int32 = 0x0208

    public static let TAG_MAX_APERTURE: Int32 = 0x020A

    public static let TAG_LENS_PROPERTIES: Int32 = 0x020B

    public static let TAG_EXTENDER: Int32 = 0x0301

    public static let TAG_EXTENDER_SERIAL_NUMBER: Int32 = 0x0302

    public static let TAG_EXTENDER_MODEL: Int32 = 0x0303

    public static let TAG_EXTENDER_FIRMWARE_VERSION: Int32 = 0x0304

    public static let TAG_CONVERSION_LENS: Int32 = 0x0403

    public static let TAG_FLASH_TYPE: Int32 = 0x1000

    public static let TAG_FLASH_MODEL: Int32 = 0x1001

    public static let TAG_FLASH_FIRMWARE_VERSION: Int32 = 0x1002

    public static let TAG_FLASH_SERIAL_NUMBER: Int32 = 0x1003

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_EQUIPMENT_VERSION, "Equipment Version")
        _tagNameMap.add(TAG_CAMERA_TYPE_2, "Camera Type 2")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_INTERNAL_SERIAL_NUMBER, "Internal Serial Number")
        _tagNameMap.add(TAG_FOCAL_PLANE_DIAGONAL, "Focal Plane Diagonal")
        _tagNameMap.add(TAG_BODY_FIRMWARE_VERSION, "Body Firmware Version")
        _tagNameMap.add(TAG_LENS_TYPE, "Lens Type")
        _tagNameMap.add(TAG_LENS_SERIAL_NUMBER, "Lens Serial Number")
        _tagNameMap.add(TAG_LENS_MODEL, "Lens Model")
        _tagNameMap.add(TAG_LENS_FIRMWARE_VERSION, "Lens Firmware Version")
        _tagNameMap.add(TAG_MAX_APERTURE_AT_MIN_FOCAL, "Max Aperture At Min Focal")
        _tagNameMap.add(TAG_MAX_APERTURE_AT_MAX_FOCAL, "Max Aperture At Max Focal")
        _tagNameMap.add(TAG_MIN_FOCAL_LENGTH, "Min Focal Length")
        _tagNameMap.add(TAG_MAX_FOCAL_LENGTH, "Max Focal Length")
        _tagNameMap.add(TAG_MAX_APERTURE, "Max Aperture")
        _tagNameMap.add(TAG_LENS_PROPERTIES, "Lens Properties")
        _tagNameMap.add(TAG_EXTENDER, "Extender")
        _tagNameMap.add(TAG_EXTENDER_SERIAL_NUMBER, "Extender Serial Number")
        _tagNameMap.add(TAG_EXTENDER_MODEL, "Extender Model")
        _tagNameMap.add(TAG_EXTENDER_FIRMWARE_VERSION, "Extender Firmware Version")
        _tagNameMap.add(TAG_CONVERSION_LENS, "Conversion Lens")
        _tagNameMap.add(TAG_FLASH_TYPE, "Flash Type")
        _tagNameMap.add(TAG_FLASH_MODEL, "Flash Model")
        _tagNameMap.add(TAG_FLASH_FIRMWARE_VERSION, "Flash Firmware Version")
        _tagNameMap.add(TAG_FLASH_SERIAL_NUMBER, "Flash Serial Number")
    }

    public init() {
        super()
        this.setDescriptor(OlympusEquipmentMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Olympus Equipment"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }
}
