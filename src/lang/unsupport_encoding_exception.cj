/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


public class UnsupportedEncodingException <: Exception {

    public init(){
        
    }

    public init(msg: String) {
        super(msg)
    }

    public func toString(): String {
        return "UnsupportedEncodingException: " + message
    }
}
public class EOFException <: Exception {
    public init(){
        
    }
    public init(msg: String) {
        super(msg)
    }
    public func toString(): String {
        return "EOFException: " + message
    }
}