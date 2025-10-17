/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public class HandlerReferenceAtom <: FullAtom {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        componentType = reader.getString(4)
        componentSubtype = reader.getString(4)
        reader.skip(4)
        reader.skip(4)
        reader.skip(4)
        componentName = reader.getString(Int32(reader.getUInt8()))
    }

    public func getComponentType(): ?String {
        return componentSubtype
    }

    var componentType: ?String = None

    var componentSubtype: ?String = None

    var componentName: String
}
