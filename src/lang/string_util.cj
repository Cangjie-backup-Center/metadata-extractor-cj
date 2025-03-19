/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.lang
import std.collection.*
import std.fs.*
import std.io.*

public class StringUtil {

    public static func join(strings: Iterable<String>,delimiter: String): String {
        var capacity = 0
        let delimLength = Int64(delimiter.size)
        var iter: Iterator<String> = strings.iterator()
        if (let Some(v) <- iter.next()) {
            capacity += v.size + delimLength
        }
        let buffer = StringBuilder()
        iter = strings.iterator()
        if(let Some(v) <- iter.next()){
            buffer.append(v)
            while(let Some(j) <- iter.next()){
                buffer.append(delimiter)
                buffer.append(j)
            }
        }
        return buffer.toString()
    }

    public static func join(strings: Array<String>,delimiter: String): String {
        var capacity = 0
        let delimLength = Int64(delimiter.size)
        for (value in strings) {
            capacity += value.size + delimLength
        }
        let buffer = StringBuilder()
        var first = true
        for (value in strings) {
            if (!first) {
                buffer.append(delimiter)
            } else {
                first = false
            }
            buffer.append(value)
        }
        return buffer.toString()
    }

    public static func fromStream(stream: InputStream): String {
        let reader = StringReader<InputStream>(stream)
        let sb = StringBuilder()
        var line: Option<String>
        while ((match (0) { case _ => line = reader.readln(); line }).isSome()) {
            sb.append(line)
            sb.append("\r\n")
        }
        return sb.toString()
    }

    public static func compare(s1: Option<String>, s2: Option<String>): Int64 {
        let null1 = s1.isNone()
        let null2 = s2.isNone()
        if (null1 && null2) {
            return 0
        } else {
            if (null1) {
                return -1
            } else {
                if (null2) {
                    return 1
                } else {
                     let res = s1.getOrThrow().compare(s2.getOrThrow())
                     match(res){
                        case Ordering.LT => return -1
                        case Ordering.EQ => return 0
                        case Ordering.GT => return 1
                    }
                }
            }
        }
    }

    public static func urlEncode(name: String): String {
        return name.replace(" ", "%20")
    }
}
