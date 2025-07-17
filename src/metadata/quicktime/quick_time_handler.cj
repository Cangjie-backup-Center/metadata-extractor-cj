/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

public interface IQuickTimeHandler{

    func shouldAcceptAtom(atom: Atom): Bool

    func shouldAcceptContainer(atom: Atom): Bool
    
    func processAtom(atom: Atom, payload: ?Array<UInt8>, context: ?QuickTimeContext): IQuickTimeHandler

    func processContainer(atom: Atom, context: QuickTimeContext): IQuickTimeHandler {
        return processAtom(atom, None, context)
    }

    func addError(message: String): Unit

    func getClassName(): String
    
}


public abstract class QuickTimeHandler<T> <: IQuickTimeHandler  where T <: QuickTimeDirectory {
    protected var metadata: Metadata = unsafe { zeroValue<Metadata>()}

    protected var directory: T = unsafe { zeroValue<T>() }

    public init(metadata: Metadata) {
        this.metadata = metadata
    }

    public func addDirectoryToMetadata(directory: T): Unit {
        this.directory = directory
        this.metadata.addDirectory(this.directory)
    }

    protected open func createDirectory(): T

    public func addError(message: String): Unit {
        directory.addError(message)
    }
}
