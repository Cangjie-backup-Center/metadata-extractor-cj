/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.collection.*


/**
 * 
 */
public class Iterables {

    public static func toList<E>(iterable: Iterable<E>): ArrayList<E> {
        let list = ArrayList<E>()
        for (item in iterable) {
            list.add(item)
        }
        return list
    }

    public static func toSet<E>(iterable: Iterable<E>): Set<E> where E <: Hashable & Equatable<E> {
        let set: Set<E> = HashSet<E>()
        for (item in iterable) {
            set.add(item)
        }
        return set
    }
}
