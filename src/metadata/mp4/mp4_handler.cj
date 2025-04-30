package metadata_extractor4cj.metadata.mp4
import metadata_extractor4cj.metadata.*


public interface IMp4Handler{

    func shouldAcceptBox(typeId: String): Bool

    func shouldAcceptContainer(typeId: String): Bool

    func processBox(typeId: String, payload: ?Array<UInt8>, boxSize: Int64, context: ?Mp4Context): IMp4Handler

    func processContainer(typeId: String, boxSize: Int64, context: Mp4Context): IMp4Handler {
        return processBox(typeId, None, boxSize, context)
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
