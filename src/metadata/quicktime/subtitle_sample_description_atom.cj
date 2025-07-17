/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-SW80
 *
 * @author Payton Garland
 */
public class SubtitleSampleDescriptionAtom <: SampleDescriptionAtom<SubtitleSampleDescriptionAtom_SubtitleSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): SubtitleSampleDescriptionAtom_SubtitleSampleDescription {
        return SubtitleSampleDescriptionAtom_SubtitleSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeSubtitleDirectory): Unit {
        if (Int64(sampleDescriptions.size) == 0) {
            return
        }
        let description = sampleDescriptions[0]
        directory.setBoolean(QuickTimeSubtitleDirectory.TAG_VERTICAL_PLACEMENT, (description.displayFlags & 0x20000000) == 0x20000000)
        directory.setBoolean(QuickTimeSubtitleDirectory.TAG_SOME_SAMPLES_FORCED, (description.displayFlags & 0x40000000) == 0x40000000)
        directory.setBoolean(QuickTimeSubtitleDirectory.TAG_ALL_SAMPLES_FORCED, (Int64(description.displayFlags) & 0xC0000000) == 0xC0000000)
        directory.setLong(QuickTimeSubtitleDirectory.TAG_DEFAULT_TEXT_BOX, description.defaultTextBox)
        directory.setInt(QuickTimeSubtitleDirectory.TAG_FONT_IDENTIFIER, description.fontIdentifier)
        match (description.fontFace) {
            case 1 => directory.setString(QuickTimeSubtitleDirectory.TAG_FONT_FACE, "Bold")
            case 2 => directory.setString(QuickTimeSubtitleDirectory.TAG_FONT_FACE, "Italic")
            case 4 => directory.setString(QuickTimeSubtitleDirectory.TAG_FONT_FACE, "Underline")
            case _ => ()
        }
        directory.setInt(QuickTimeSubtitleDirectory.TAG_FONT_SIZE, description.fontSize)
        directory.setIntArray(QuickTimeSubtitleDirectory.TAG_FOREGROUND_COLOR, description.foregroundColor)
    }
}


public class SubtitleSampleDescriptionAtom_SubtitleSampleDescription <: SampleDescription {
    var displayFlags: Int32 = 0

    var defaultTextBox: Int64 = 0

    var fontIdentifier: Int32 = 0

    var fontFace: Int32 = 0

    var fontSize: Int32 = 0

    var foregroundColor: Array<Int32>

    public init(reader: SequentialReader) {
        super(reader)
        displayFlags = reader.getInt32()
        reader.skip(1)
        reader.skip(1)
        reader.skip(4)
        defaultTextBox = reader.getInt64()
        reader.skip(4)
        fontIdentifier = Int32(reader.getInt16())
        fontFace = Int32(reader.getInt8())
        fontSize = Int32(reader.getInt8())
        foregroundColor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
    }
}
