/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.riff

public interface RiffHandler {

    func shouldAcceptRiffIdentifier(identifier: String): Bool

    func shouldAcceptChunk(fourCC: String): Bool

    func shouldAcceptList(fourCC: String): Bool

    func processChunk(fourCC: String, payload: Array<Byte>): Unit

    func addError(message: String): Unit
}