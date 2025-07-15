/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package metadata_extractor4cj.metadata.quicktime

/**
 * https://developer.apple.com/library/content/documentation/QuickTime/QTFF/QTFFChap3/qtff3.html#//apple_ref/doc/uid/TP40000939-CH205-57428
 *
 * @author Payton Garland
 */
public class TextSampleDescriptionAtom <: SampleDescriptionAtom<TextSampleDescriptionAtom_TextSampleDescription> {
    public init(reader: SequentialReader, atom: Atom) {
        super(reader, atom)
        this.addSampleDescription(getSampleDescription(reader))
    }

    public override func getSampleDescription(reader: SequentialReader): TextSampleDescriptionAtom_TextSampleDescription {
        return TextSampleDescriptionAtom_TextSampleDescription(reader)
    }

    public func addMetadata(directory: QuickTimeTextDirectory): Unit {
        if (sampleDescriptions.size == 0) {
            return
        }
        let description = sampleDescriptions[0]
        directory.setBoolean(QuickTimeTextDirectory.TAG_AUTO_SCALE, (description.displayFlags & 0x0002) == 0x0002)
        directory.setBoolean(QuickTimeTextDirectory.TAG_MOVIE_BACKGROUND_COLOR, (description.displayFlags & 0x0008) == 0x0008)
        directory.setBoolean(QuickTimeTextDirectory.TAG_SCROLL_IN, (description.displayFlags & 0x0020) == 0x0020)
        directory.setBoolean(QuickTimeTextDirectory.TAG_SCROLL_OUT, (description.displayFlags & 0x0040) == 0x0040)
        directory.setString(QuickTimeTextDirectory.TAG_HORIZONTAL_SCROLL, if ((description.displayFlags & 0x0080) == 0x0080) { "Horizontal" } else { "Vertical" })
        directory.setString(QuickTimeTextDirectory.TAG_REVERSE_SCROLL, if ((description.displayFlags & 0x0100) == 0x0100) { "Reverse" } else { "Normal" })
        directory.setBoolean(QuickTimeTextDirectory.TAG_CONTINUOUS_SCROLL, (description.displayFlags & 0x0200) == 0x0200)
        directory.setBoolean(QuickTimeTextDirectory.TAG_DROP_SHADOW, (description.displayFlags & 0x1000) == 0x1000)
        directory.setBoolean(QuickTimeTextDirectory.TAG_ANTI_ALIAS, (description.displayFlags & 0x2000) == 0x2000)
        directory.setBoolean(QuickTimeTextDirectory.TAG_KEY_TEXT, (description.displayFlags & 0x4000) == 0x4000)
        match (description.textJustification) {
            case 0 => directory.setString(QuickTimeTextDirectory.TAG_JUSTIFICATION, "Left")
            case 1 => directory.setString(QuickTimeTextDirectory.TAG_JUSTIFICATION, "Center")
            case -1 => directory.setString(QuickTimeTextDirectory.TAG_JUSTIFICATION, "Right")
            case _ => ()
        }
        directory.setIntArray(QuickTimeTextDirectory.TAG_BACKGROUND_COLOR, description.backgroundColor)
        directory.setLong(QuickTimeTextDirectory.TAG_DEFAULT_TEXT_BOX, description.defaultTextBox)
        directory.setInt(QuickTimeTextDirectory.TAG_FONT_NUMBER, description.fontNumber)
        match (description.fontFace) {
            case 0x0001 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Bold")
            case 0x0002 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Italic")
            case 0x0004 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Underline")
            case 0x0008 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Outline")
            case 0x0010 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Shadow")
            case 0x0020 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Condense")
            case 0x0040 => directory.setString(QuickTimeTextDirectory.TAG_FONT_FACE, "Extend")
            case _ => ()
        }
        directory.setIntArray(QuickTimeTextDirectory.TAG_FOREGROUND_COLOR, description.foregroundColor)
        directory.setString(QuickTimeTextDirectory.TAG_NAME, description.textName)
    }
}


public class TextSampleDescriptionAtom_TextSampleDescription <: SampleDescription {
    var displayFlags: Int32 = 0

    var textJustification: Int32 = 0

    var backgroundColor: Array<Int32>

    var defaultTextBox: Int64 = 0

    var fontNumber: Int32 = 0

    var fontFace: Int32 = 0

    var foregroundColor: Array<Int32>

    var textName: String

    public init(reader: SequentialReader) {
        super(reader)
        displayFlags = reader.getInt32()
        textJustification = reader.getInt32()
        backgroundColor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
        defaultTextBox = reader.getInt64()
        reader.skip(8)
        fontNumber = reader.getUInt16()
        fontFace = reader.getUInt16()
        reader.skip(1)
        reader.skip(2)
        foregroundColor = [reader.getUInt16(), reader.getUInt16(), reader.getUInt16()]
        textName = reader.getString(Int32(reader.getUInt8()))
    }
}
