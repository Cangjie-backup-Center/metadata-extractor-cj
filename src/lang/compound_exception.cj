/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.io.*

/**
 * Represents a compound exception, as modelled in JDK 1.4, but
 * unavailable in previous versions.  This class allows support
 * of these previous JDK versions.
 *
 * 
 */
public open class CompoundException <: Exception {
    private static let serialVersionUID = -9207883813472069925

    private let _innerException: ?Exception

    public init(msg: String) {
        this(msg, None)
    }

    public init(exception: Exception) {
        this("", exception)
    }

    public init(msg: String, innerException: ?Exception) {
        super(msg)
        _innerException = innerException
    }

    public func getInnerException(): Exception {
        return _innerException.getOrThrow()
    }

    public override func toString(): String {
        let string = StringBuilder()
        string.append(super.toString())
        if (_innerException.isSome()) {
            string.append("\n")
            string.append("--- inner exception ---")
            string.append("\n")
            string.append(_innerException.toString())
        }
        return string.toString()
    }
}
