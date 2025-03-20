/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.imaging
import std.math.*


public class PhotographicConversions {
    public static let ROOT_TWO = sqrt(2.0)

    public init() {
        throw Exception("Not intended for instantiation.")
    }

    /**
     * Converts an aperture value to its corresponding F-stop number.
     *
     * @param aperture the aperture value to convert
     * @return the F-stop number of the specified aperture
     */
    public static func apertureToFStop(aperture: Float64): Float64 {
        return pow(ROOT_TWO, aperture)
    }

    /**
     * Converts a shutter speed to an exposure time.
     *
     * @param shutterSpeed the shutter speed to convert
     * @return the exposure time of the specified shutter speed
     */
    public static func shutterSpeedToExposureTime(shutterSpeed: Float64): Float64 {
        return 1.0 / exp(shutterSpeed * log(2.0))
    }
}
