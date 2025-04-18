/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.iptc
import metadata_extractor4cj.metadata.*


public class Iso2022Converter {
    private static let ISO_8859_1:String = "ISO-8859-1"

    private static let UTF_8:String = "UTF-8"

    private static let LATIN_CAPITAL_A:UInt8 = 0x41

    private static let DOT:Int32 = 0xe280a2

    private static let LATIN_CAPITAL_G:UInt8 = 0x47

    private static let PERCENT_SIGN:UInt8 = 0x25

    private static let MINUS_SIGN:UInt8 = 0x2D

    private static let DOT_SIGN:UInt8 = 0x2E

    private static let ESC:UInt8 = 0x1B

    public static func convertISO2022CharsetToCharset(bytes: Array<UInt8>): ?String {
        if (Int64(bytes.size) > 2 && Int64(bytes[0]) == Int64(ESC) && Int64(bytes[1]) == Int64(PERCENT_SIGN) && Int64(bytes[2]) == Int64(LATIN_CAPITAL_G)) {
            return UTF_8
        }
        if (Int64(bytes.size) > 2 && Int64(bytes[0]) == Int64(ESC) && Int64(bytes[1]) == Int64(DOT_SIGN) && Int64(bytes[2]) == Int64(LATIN_CAPITAL_A)) {
            return ISO_8859_1
        }
        if (Int64(bytes.size) > 3 && Int64(bytes[0]) == Int64(ESC) && (Int64(bytes[3]) & 0xFF | ((Int64(bytes[2]) & 0xFF) << 8) | ((Int64(bytes[1]) & 0xFF) << 16)) == Int64(DOT) && Int64(bytes[4]) == Int64(LATIN_CAPITAL_A)) {
            return ISO_8859_1
        }
        if (Int64(bytes.size) > 2 && Int64(bytes[0]) == Int64(ESC) && Int64(bytes[1]) == Int64(MINUS_SIGN) && Int64(bytes[2]) == Int64(LATIN_CAPITAL_A)) {
            return ISO_8859_1
        }
        return None
    }

}
