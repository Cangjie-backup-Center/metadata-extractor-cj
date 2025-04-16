/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.mp4


public class Mp4Context {

    public var creationTime: ?Int64 = 0

    public var modificationTime: ?Int64 = 0

    public var timeScale: ?Int64 = 0

    public var duration:?Int64 = 0

    public var language: ?String = ""

    public func toString(): String {
        return "Mp4Context{creationTime=${creationTime.toString()}, modificationTime=${modificationTime.toString()}, timeScale=${timeScale.toString()}, duration=${duration.toString()}, language=${language}"
    }
}
