/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import charset4cj.charset.*
import charset4cj.charset.encoding.*
import metadata_extractor4cj.tools.*

public class StringValue {
    private let _bytes: Array<UInt8>

    private let _charset: Charset

    public init(bytes: Array<UInt8>, charset: Charset) {
        _bytes = bytes
        _charset = charset
    }

    public func getBytes(): Array<UInt8> {
        return _bytes
    }

    public func getCharset(): Charset {
        return _charset
    }

    public func toString(): String {
        return toString(_charset)
    }
    /*
    * 自定义字符集 byte[] 转 String 方法 
    * @param charset 字符集 Charsets.forName("UTF-8")  Charsets.UTF8 Charsets.GBK
    * 
    */
    public func toString(charset: Charset): String {
        return OtherUtil.bytes2StringByChartSet(_bytes, charset)
    }
} 
