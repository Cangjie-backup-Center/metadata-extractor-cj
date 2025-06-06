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

    public func getName(): String {
        return _name.getOrThrow()
    }

    public func getAge(): Age {
        return _age.getOrThrow()
    }

    public func getClassTypeName(){
        return "Face"
    }

    public  func equals(o: Object): Bool {
        if (refEq(this, o)) {
            return true
        }
        let face = (o as Face).getOrThrow()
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
        if (_age.isSome()) {
            if (!_age.getOrThrow().equals(face._age.getOrThrow())) {
                return false
            }
        } else {
            if (face._age.isSome()) {
                return false
            }
        }
        if (_name.isSome()) {
            if (_name.getOrThrow()!=(face._name.getOrThrow())) {
                return false
            }
        } else {
            if (face._name.isSome()) {
                return false
            }
        }
        return true
    }

    public func hashCode(): Int32 {
        var result = _x;
        result = 31 * result + _y;
        result = 31 * result + _width;
        result = 31 * result + _height;
        if(_name.isSome()){
             result = 31 * result + Int32(_name.getOrThrow().hashCode())
        }
        if(_age.isSome()){
             result = 31 * result +  Int32(_age.getOrThrow().hashCode())
        }
        return result;
    }


    public func toString():String{
        var result = StringBuilder();
        result.append(" height: ")
        result.append(_height)
        if (_name.isSome()) {
            result.append(" name: ")
            result.append(_name)
        }
        if (_age.isSome()) {
            result.append(" age: ")
            result.append(_age.getOrThrow().toFriendlyString())
        }
        return result.toString()
    }
}
