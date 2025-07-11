/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif


public class LeicaMakernoteDirectory <: Directory {

    private static let _class_Name = "LeicaMakernoteDirectory"

    public static let TAG_QUALITY: Int32 = 0x0300

    public static let TAG_USER_PROFILE: Int32 = 0x0302

    public static let TAG_SERIAL_NUMBER: Int32 = 0x0303

    public static let TAG_WHITE_BALANCE: Int32 = 0x0304

    public static let TAG_LENS_TYPE: Int32 = 0x0310

    public static let TAG_EXTERNAL_SENSOR_BRIGHTNESS_VALUE: Int32 = 0x0311

    public static let TAG_MEASURED_LV: Int32 = 0x0312

    public static let TAG_APPROXIMATE_F_NUMBER: Int32 = 0x0313

    public static let TAG_CAMERA_TEMPERATURE: Int32 = 0x0320

    public static let TAG_COLOR_TEMPERATURE: Int32 = 0x0321

    public static let TAG_WB_RED_LEVEL: Int32 = 0x0322

    public static let TAG_WB_GREEN_LEVEL: Int32 = 0x0323

    public static let TAG_WB_BLUE_LEVEL: Int32 = 0x0324

    public static let TAG_CCD_VERSION: Int32 = 0x0330

    public static let TAG_CCD_BOARD_VERSION: Int32 = 0x0331

    public static let TAG_CONTROLLER_BOARD_VERSION: Int32 = 0x0332

    public static let TAG_M16_C_VERSION: Int32 = 0x0333

    public static let TAG_IMAGE_ID_NUMBER: Int32 = 0x0340

    private static let _tagNameMap = HashMap<Int32, String>()

    static init() {
        _tagNameMap.add(TAG_QUALITY, "Quality")
        _tagNameMap.add(TAG_USER_PROFILE, "User Profile")
        _tagNameMap.add(TAG_SERIAL_NUMBER, "Serial Number")
        _tagNameMap.add(TAG_WHITE_BALANCE, "White Balance")
        _tagNameMap.add(TAG_LENS_TYPE, "Lens Type")
        _tagNameMap.add(TAG_EXTERNAL_SENSOR_BRIGHTNESS_VALUE, "External Sensor Brightness Value")
        _tagNameMap.add(TAG_MEASURED_LV, "Measured LV")
        _tagNameMap.add(TAG_APPROXIMATE_F_NUMBER, "Approximate F Number")
        _tagNameMap.add(TAG_CAMERA_TEMPERATURE, "Camera Temperature")
        _tagNameMap.add(TAG_COLOR_TEMPERATURE, "Color Temperature")
        _tagNameMap.add(TAG_WB_RED_LEVEL, "WB Red Level")
        _tagNameMap.add(TAG_WB_GREEN_LEVEL, "WB Green Level")
        _tagNameMap.add(TAG_WB_BLUE_LEVEL, "WB Blue Level")
        _tagNameMap.add(TAG_CCD_VERSION, "CCD Version")
        _tagNameMap.add(TAG_CCD_BOARD_VERSION, "CCD Board Version")
        _tagNameMap.add(TAG_CONTROLLER_BOARD_VERSION, "Controller Board Version")
        _tagNameMap.add(TAG_M16_C_VERSION, "M16 C Version")
        _tagNameMap.add(TAG_IMAGE_ID_NUMBER, "Image ID Number")
    }

    public init() {
        super()
        this.setDescriptor(LeicaMakernoteDescriptor(this))
    }

    public override func getName(): String {
        return "Leica Makernote"
    }

    protected override func getTagNameMap(): HashMap<Int32, String> {
        return _tagNameMap
    }

    public override func getClassName():String {
        return _class_Name
    }
}
