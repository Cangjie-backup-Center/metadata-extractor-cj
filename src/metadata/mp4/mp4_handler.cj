package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*


public interface IMp4Handler{

    func shouldAcceptBox(Type: String): Bool

    func shouldAcceptContainer(Type: String): Bool

    func processBox(Type: String, payload: ?Array<UInt8>, boxSize: ?Int64, context: Mp4Context): IMp4Handler

    func processContainer(Type: String, boxSize: ?Int64, context: Mp4Context): IMp4Handler {
        return processBox(Type, None, boxSize, context)
    }

    func addError(message: String): Unit
}

public abstract class Mp4Handler<T> <: IMp4Handler where T <: Mp4Directory {
    protected var metadata: Metadata

    protected var directory: T = unsafe { zeroValue<T>() }

    public init(metadata: Metadata) {
        this.metadata = metadata
    }

    public func addDirectoryToMetadata(directory: T): Unit {
        this.directory = directory
        this.metadata.addDirectory(this.directory)
    }

    protected open func getDirectory(): T 

    public func addError(message: String): Unit {
        directory.addError(message)
    }
}
