/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime


/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap2/qtff2.html#//apple_ref/doc/uid/TP40000939-CH204-BBCGFGJG
 *
 * @author Payton Garland
 */
public class MovieHeaderAtom <: FullAtom {
    private var creationTime: Int64 = 0

    private var modificationTime: Int64 = 0

    private var timescale: Int64 = 0

    private var duration: Int64 = 0

    private var preferredRate: Int32 = 0

    private var preferredVolume: Int32 = 0

    private var matrixStructure: Array<Int32>

    private var previewTime: Int64 = 0

    private var previewDuration: Int64 = 0

    private var posterTime: Int64 = 0

    private var selectionTime: Int64 = 0

    private var selectionDuration: Int64 = 0

    private var currentTime: Int64 = 0

    private var nextTrackID: Int64 = 0

    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        creationTime = reader.getUInt32()
        modificationTime = reader.getUInt32()
        timescale = reader.getUInt32()
        duration = reader.getUInt32()
        preferredRate = reader.getInt32()
        preferredVolume = Int32(reader.getInt16())
        reader.skip(10)
        matrixStructure = [
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32(), 
            reader.getInt32()]
        previewTime = reader.getUInt32()
        previewDuration = reader.getUInt32()
        posterTime = reader.getUInt32()
        selectionTime = reader.getUInt32()
        selectionDuration = reader.getUInt32()
        currentTime = reader.getUInt32()
        nextTrackID = reader.getUInt32()
    }

    public func addMetadata(directory: QuickTimeDirectory): Unit {
        directory.setDate(QuickTimeDirectory.TAG_CREATION_TIME, DateUtil.get1Jan1904EpochDate(creationTime))
        directory.setDate(QuickTimeDirectory.TAG_MODIFICATION_TIME, DateUtil.get1Jan1904EpochDate(modificationTime))
        directory.setLong(QuickTimeDirectory.TAG_DURATION, duration)
        directory.setLong(QuickTimeDirectory.TAG_TIME_SCALE, timescale)
        directory.setRational(QuickTimeDirectory.TAG_DURATION_SECONDS, Rational(duration, timescale))
        let preferredRateInteger = Float64((Int64(preferredRate) & 0xFFFF0000) >> 16)
        let preferredRateFraction = (Float64(preferredRate & 0x0000FFFF)) / 16.0
        directory.setDouble(QuickTimeDirectory.TAG_PREFERRED_RATE, preferredRateInteger + preferredRateFraction)
        let preferredVolumeInteger = Float64((preferredVolume & 0xFF00) >> 8)
        let preferredVolumeFraction = (Float64(preferredVolume & 0x00FF)) / 8.0
        directory.setDouble(QuickTimeDirectory.TAG_PREFERRED_VOLUME, preferredVolumeInteger + preferredVolumeFraction)
        directory.setLong(QuickTimeDirectory.TAG_PREVIEW_TIME, previewTime)
        directory.setLong(QuickTimeDirectory.TAG_PREVIEW_DURATION, previewDuration)
        directory.setLong(QuickTimeDirectory.TAG_POSTER_TIME, posterTime)
        directory.setLong(QuickTimeDirectory.TAG_SELECTION_TIME, selectionTime)
        directory.setLong(QuickTimeDirectory.TAG_SELECTION_DURATION, selectionDuration)
        directory.setLong(QuickTimeDirectory.TAG_CURRENT_TIME, currentTime)
        directory.setLong(QuickTimeDirectory.TAG_NEXT_TRACK_ID, nextTrackID)
    }
}
