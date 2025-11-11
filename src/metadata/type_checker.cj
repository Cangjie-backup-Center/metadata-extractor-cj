/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata

public interface TypeChecker {
    func getByteCount(): Int64

    func checkType(bytes: Array<UInt8>): FileType // cjlint-ignore !G.SEC.01 description
}
