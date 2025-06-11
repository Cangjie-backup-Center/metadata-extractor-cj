/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.photoshop


/**
 * Represents a knot created by Photoshop:
 *
 * <ul>
 *   <li>Linked knot</li>
 *   <li>Unlinked knot</li>
 * </ul>
 *
 * @author Payton Garland
 */
public class Knot {
    private let _points = Array<Float64>(6) { _ => 0.0 }

    private let _type: String

    public init(Type: String) {
        _type = Type
    }

    /**
     * Add an individual coordinate value (x or y) to
     * points array (6 points per knot)
     *
     * @param index location of point to be added in points
     * @param point coordinate value to be added to points
     */
    public func setPoint(index: Int64, point: Float64): Unit {
        _points[index] = point
    }

    /**
     * Get an individual coordinate value (x or y)
     *
     * @return an individual coordinate value
     */
    public func getPoint(index: Int64): Float64 {
        return _points[index]
    }

    /**
     * Get the type of knot (linked or unlinked)
     *
     * @return the type of knot
     */
    public func getType(): String {
        return this._type
    }
}
