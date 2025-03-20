/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang

/**
 * Models a key/value pair, where both are non-null {@link StringValue} objects.
 *
 * 
 */
public class KeyValuePair {
    private let _key: String

    private let _value: StringValue

    public init(key: String, value: StringValue) {
        _key = key
        _value = value
    }

    public func getKey(): String {
        return _key
    }

    public func getValue(): StringValue {
        return _value
    }
}
