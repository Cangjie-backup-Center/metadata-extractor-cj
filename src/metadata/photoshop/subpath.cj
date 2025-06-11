/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


public class Subpath {
    private let _knots = ArrayList<Knot>()

    private let _type: String

    public init() {
        this("")
    }

    public init(Type: String) {
        _type = Type
    }

    /**
     * Appends a knot (set of 3 points) into the list
     */
    public func add(knot: Knot): Unit {
        _knots.add(knot)
    }

    /**
     * Gets size of knots list
     *
     * @return size of knots ArrayList
     */
    public func size(): Int64 {
        return Int64(_knots.size)
    }

    public func getKnots(): Iterable<Knot> {
        return _knots
    }

    public func getType(): String {
        return _type
    }
}
