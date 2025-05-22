/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.exif

public abstract class DirectoryTiffHandler <: TiffHandler {
    private let _directoryStack = ArrayStack<Directory>()

    private var _rootParentDirectory: ?Directory

    protected var _currentDirectory: ?Directory = None

    protected let _metadata: Metadata

    protected init(metadata: Metadata, parentDirectory: ?Directory) {
        _metadata = metadata
        _rootParentDirectory = parentDirectory
    }

    public func endingIFD(): Unit {
        if(_directoryStack.isEmpty()){
            _currentDirectory = None
        }else{
            //peek()获取栈顶的元素，该操作不会做出栈操作，只查看栈顶的元素。当栈为空时，返回 None
            _currentDirectory = _directoryStack.peek()
            _directoryStack.remove()
        }
    }

    protected func pushDirectory(directory: Directory): Unit {
        if (let Some(c)  <-  _currentDirectory) {
            _directoryStack.add(c)
            directory.setParent(c)
        } else {
            if (let Some(v) <- _rootParentDirectory) {
                directory.setParent(v)
                _rootParentDirectory = None
            }
        }
        _currentDirectory = directory
        _metadata.addDirectory(_currentDirectory)
    }

    public func warn(message: String): Unit {
        getCurrentOrErrorDirectory().getOrThrow().addError(message)
    }

    public func error(message: String): Unit {
        getCurrentOrErrorDirectory().getOrThrow().addError(message)
    }

    private func getCurrentOrErrorDirectory(): ?Directory {
        if (_currentDirectory.isSome()) {
            return _currentDirectory
        }
        let error = _metadata.getFirstDirectoryOfType("ErrorDirectory")
        if (error.isSome()) {
            return error
        }
        pushDirectory(ErrorDirectory())
        return _currentDirectory
    }

    public func setByteArray(tagId: Int32, bytes: Array<UInt8>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setByteArray(tagId, bytes)
        }
    }

    public func setString(tagId: Int32, string: StringValue): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setStringValue(tagId, string)
        }
    }

    public func setRational(tagId: Int32, rational: Rational): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setRational(tagId, rational)
        }
    }

    public func setRationalArray(tagId: Int32, array: Array<Rational>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setRationalArray(tagId, array)
        }
    }

    public func setFloat(tagId: Int32, float32: Float32): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setFloat(tagId, float32)
        }
    }

    public func setFloatArray(tagId: Int32, array: Array<Float32>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setFloatArray(tagId, array)
        }
    }

    public func setDouble(tagId: Int32, double64: Float64): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setDouble(tagId, double64)
        }
    }

    public func setDoubleArray(tagId: Int32, array: Array<Float64>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setDoubleArray(tagId, array)
        }
    }

    public func setInt8s(tagId: Int32, int8s: UInt8): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setInt(tagId, Int32(int8s))
        }
    }

    public func setInt8sArray(tagId: Int32, array: Array<UInt8>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setByteArray(tagId, array)
        }
    }

    public func setInt8u(tagId: Int32, int8u: Int16): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setInt(tagId, Int32(int8u))
        }
    }

    public func setInt8uArray(tagId: Int32, array: Array<Int16>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setObjectArray(tagId, array)
        }
    }

    public func setInt16s(tagId: Int32, int16s: Int32): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setInt(tagId, int16s)
        }
    }

    public func setInt16sArray(tagId: Int32, array: Array<Int16>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setObjectArray(tagId, array)
        }
    }

    public func setInt16u(tagId: Int32, int16u: Int32): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setInt(tagId, int16u)
        }
    }

    public func setInt16uArray(tagId: Int32, array: Array<Int32>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setObjectArray(tagId, array)
        }
    }

    public func setInt32s(tagId: Int32, int32s: Int32): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setInt(tagId, int32s)
        }
    }

    public func setInt32sArray(tagId: Int32, array: Array<Int32>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setIntArray(tagId, array)
        }
    }

    public func setInt32u(tagId: Int32, int32u: Int64): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setLong(tagId, int32u)
        }
    }

    public func setInt32uArray(tagId: Int32, array: Array<Int64>): Unit {
        if(let Some(v) <- _currentDirectory){
            v.setObjectArray(tagId, array)
        }
    }
}
