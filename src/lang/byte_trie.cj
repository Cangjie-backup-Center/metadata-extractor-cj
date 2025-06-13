/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang


/**
 * Stores values using a prefix tree (aka 'trie', i.e. reTRIEval data structure).
 *
 * @param <T> the type of value to store for byte sequences
 */
public class ByteTrie<T> {

    private let _root = ByteTrie_ByteTrieNode<T>()

    private var _maxDepth: Int64 = 0

    public func find(bytes: Array<UInt8>): T {
        return find(bytes, 0, Int64(bytes.size))
    }

    public func find(bytes: Array<UInt8>,offset: Int64,count: Int64): T {
        let maxIndex = offset + count
        if (maxIndex > Int64(bytes.size)) {
            throw IndexOutOfBoundsException()
        }
        var node: ByteTrie_ByteTrieNode<T> = _root
        var value = node._value
        for (i in offset..maxIndex) {
            let b = bytes[i]
            let child = node._children.get(b)
            if (child.isNone()) {
                break
            }
            node = child.getOrThrow()
            if (node._value.isSome()) {
                value = node._value
            }
        }
        return value.getOrThrow()
    }

    public func addPath(value: T, parts: Array<Array<UInt8>>): Unit {
        var depth = 0
        var node: ByteTrie_ByteTrieNode<T> = _root
        for (part in parts) {
            for (b in part) {
                var child = node._children.get(b)
                if (child.isNone()) {
                    child = ByteTrie_ByteTrieNode<T>()
                    node._children.add(b, child.getOrThrow())
                }
                node = child.getOrThrow()
                depth++
            }
        }
        if (depth == 0) {
            throw IllegalArgumentException("Parts must contain at least one byte.")
        }
        node.setValue(value)
        _maxDepth = max(_maxDepth, depth)
    }

    public func setDefaultValue(defaultValue: T): Unit {
        _root.setValue(defaultValue)
    }

    public func getMaxDepth(): Int64 {
        return _maxDepth
    }
}

extend<T> ByteTrie<T> <: Equatable<ByteTrie<T>> {
    public operator func == (that: ByteTrie<T>): Bool {
        return refEq(this, that)
    }

    public operator func != (that: ByteTrie<T>): Bool {
        return !(this == that)
    }
}

class ByteTrie_ByteTrieNode<T> {

    public let _children: HashMap<UInt8, ByteTrie_ByteTrieNode<T>> = HashMap<UInt8, ByteTrie_ByteTrieNode<T>>()

    public var _value: Option<T> = None

    public func setValue(value: T): Unit {
        if (_value.isSome()) {
            throw Exception("Value already set for this trie node")
        }
        _value = value
    }
}

extend<T> ByteTrie_ByteTrieNode<T> <: Equatable<ByteTrie_ByteTrieNode<T>> {
    public operator func == (that: ByteTrie_ByteTrieNode<T>): Bool {
        return refEq(this, that)
    }

    public operator func != (that: ByteTrie_ByteTrieNode<T>): Bool {
        return !(this == that)
    }
}
