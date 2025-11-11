/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata

public class Face {
    private let _x: Int32

    private let _y: Int32

    private let _width: Int32

    private let _height: Int32

    private let _name: ?String

    private let _age: ?Age

    public init(x: Int32, y: Int32, width: Int32, height: Int32, name: ?String, age: ?Age) {
        _x = x
        _y = y
        _width = width
        _height = height
        _name = name
        _age = age
    }

    public func getX(): Int32 {
        return _x
    }

    public func getY(): Int32 {
        return _y
    }

    public func getWidth(): Int32 {
        return _width
    }

    public func getHeight(): Int32 {
        return _height
    }

    public func getName(): ?String {
        return _name
    }

    public func getAge(): ?Age {
        return _age
    }

    public func getClassTypeName():String{
        return "Face"
    }

    public  func equals(o: Object): Bool {
        if (refEq(this, o)) {
            return true
        }
        if(let Some(face) <- (o as Face)){
            if (this.getClassTypeName() != face.getClassTypeName()) {
                return false
            }
            
            if (_height != face._height) {
                return false
            }
            if (_width != face._width) {
                return false
            }
            if (_x != face._x) {
                return false
            }
            if (_y != face._y) {
                return false
            }
            if (let Some(v) <- _age  && let Some(w) <- face._age) {
                if (!v.equals(w)) {
                    return false
                }
            }

            if (let Some(v) <- _name  && let Some(w) <- face._name) {
                if (v != w) {
                    return false
                }
            } 
        }
        return true
    }

    @OverflowWrapping
    public func hashCode(): Int64 {
        var result = _x;
        result = 31 * result + _y;
        result = 31 * result + _width;
        result = 31 * result + _height;
        if(let Some(v) <- _name){
             result = 31 * result + Int32(v.hashCode())
        }
        if(let Some(v) <- _age){
             result = 31 * result +  Int32(v.hashCode())
        }
        return Int64(result)
    }


    public func toString():String{
        var result = StringBuilder();
        result.append("x: ${_x}")
        result.append(" y: ${_y}")
        result.append(" width: ${_width}")
        result.append(" height: ${_height}")
        if (let Some(v) <- _name) {
            result.append(" name: ${v}")
        }
        if (let Some(v) <- _age) {
            result.append(" age: ${v.toFriendlyString()}")
        }
        return result.toString()
    }
}
