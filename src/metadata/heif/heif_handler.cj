/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.heif


public interface IheifHandler{

    prop metadata:Metadata
    
    func shouldAcceptBox(box: CustomizeBox): Bool

    func shouldAcceptContainer(box: CustomizeBox): Bool

    func processBox(box: CustomizeBox, payload: ?Array<UInt8>): IheifHandler

    /**
     * There is potential for a box to both contain other boxes and contain information, so this method will
     * handle those occurrences.
     */
    func processContainer(box: CustomizeBox, reader: SequentialReader): Unit

}

public abstract  class HeifHandler<T> <: IheifHandler where T <: HeifDirectory {

    protected var metadatInstace: Metadata

    protected var directory: T = unsafe { zeroValue<T>() }

    public init(metadata: Metadata) {
        this.metadatInstace = metadata
    }

    public prop metadata:Metadata{
        get(){
            metadatInstace
        }
    }
        
    public func addDirectoryToMetadata(directory: T): Unit {
        this.directory = directory
        this.metadata.addDirectory(this.directory)
    }

    protected func getDirectory(): T
}