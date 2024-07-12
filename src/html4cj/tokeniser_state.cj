/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2023-2023. All rights resvered.
 */
package html4cj

abstract class TokeniserState <: ToString {
    static let nullChar: Char = '\u{0}'
    public static let attributeNameCharsSorted = ['\t', '\n', '\f', '\r', ' ', '"', '\'', '/', '<', '=', '>']
    public static let attributeValueUnquoted = [
        nullChar,
        '\t',
        '\n',
        '\f',
        '\r',
        ' ',
        '"',
        '&',
        '\'',
        '<',
        '=',
        '>',
        '`'
    ]
    protected static let replacementChar: Char = Tokeniser.replacementChar
    protected static let replacementStr: String = Tokeniser.replacementChar.toString()
    protected static let eof: Char = CharacterReader.EOF

    static let Data = Data()
    static let CharacterReferenceInData = CharacterReferenceInData()
    static let Rcdata = Rcdata()
    static let CharacterReferenceInRcdata = CharacterReferenceInRcdata()
    static let Rawtext = Rawtext()
    static let ScriptData = ScriptData()
    static let PLAINTEXT = PLAINTEXT()
    static let TagOpen = TagOpen()
    static let EndTagOpen = EndTagOpen()
    static let TagName = TagName()
    static let RcdataLessthanSign = RcdataLessthanSign()
    static let RCDATAEndTagOpen = RCDATAEndTagOpen()
    static let RCDATAEndTagName = RCDATAEndTagName()
    static let RawtextLessthanSign = RawtextLessthanSign()
    static let RawtextEndTagOpen = RawtextEndTagOpen()
    static let RawtextEndTagName = RawtextEndTagName()
    static let ScriptDataLessthanSign = ScriptDataLessthanSign()
    static let ScriptDataEndTagOpen = ScriptDataEndTagOpen()
    static let ScriptDataEndTagName = ScriptDataEndTagName()
    static let ScriptDataEscapeStart = ScriptDataEscapeStart()
    static let ScriptDataEscapeStartDash = ScriptDataEscapeStartDash()
    static let ScriptDataEscaped = ScriptDataEscaped()
    static let ScriptDataEscapedDash = ScriptDataEscapedDash()
    static let ScriptDataEscapedDashDash = ScriptDataEscapedDashDash()
    static let ScriptDataEscapedLessthanSign = ScriptDataEscapedLessthanSign()
    static let ScriptDataEscapedEndTagOpen = ScriptDataEscapedEndTagOpen()
    static let ScriptDataEscapedEndTagName = ScriptDataEscapedEndTagName()
    static let ScriptDataDoubleEscapeStart = ScriptDataDoubleEscapeStart()
    static let ScriptDataDoubleEscaped = ScriptDataDoubleEscaped()
    static let ScriptDataDoubleEscapedDash = ScriptDataDoubleEscapedDash()
    static let ScriptDataDoubleEscapedDashDash = ScriptDataDoubleEscapedDashDash()
    static let ScriptDataDoubleEscapedLessthanSign = ScriptDataDoubleEscapedLessthanSign()
    static let ScriptDataDoubleEscapeEnd = ScriptDataDoubleEscapeEnd()
    static let BeforeAttributeName = BeforeAttributeName()
    static let AttributeName = AttributeName()
    static let AfterAttributeName = AfterAttributeName()
    static let BeforeAttributeValue = BeforeAttributeValue()
    static let AttributeValue_doubleQuoted = AttributeValue_doubleQuoted()
    static let AttributeValue_singleQuoted = AttributeValue_singleQuoted()
    static let AttributeValue_unquoted = AttributeValue_unquoted()
    static let AfterAttributeValue_quoted = AfterAttributeValue_quoted()
    static let SelfClosingStartTag = SelfClosingStartTag()
    static let BogusComment = BogusComment()
    static let MarkupDeclarationOpen = MarkupDeclarationOpen()
    static let CommentStart = CommentStart()
    static let CommentStartDash = CommentStartDash()
    static let CommentState = CommentState()
    static let CommentEndDash = CommentEndDash()
    static let CommentEnd = CommentEnd()
    static let CommentEndBang = CommentEndBang()
    static let Doctype = DoctypeState()
    static let BeforeDoctypeName = BeforeDoctypeName()
    static let DoctypeName = DoctypeName()
    static let AfterDoctypeName = AfterDoctypeName()
    static let AfterDoctypePublicKeyword = AfterDoctypePublicKeyword()
    static let BeforeDoctypePublicIdentifier = BeforeDoctypePublicIdentifier()
    static let DoctypePublicIdentifier_doubleQuoted = DoctypePublicIdentifier_doubleQuoted()
    static let DoctypePublicIdentifier_singleQuoted = DoctypePublicIdentifier_singleQuoted()
    static let AfterDoctypePublicIdentifier = AfterDoctypePublicIdentifier()
    static let BetweenDoctypePublicAndSystemIdentifiers = BetweenDoctypePublicAndSystemIdentifiers()
    static let AfterDoctypeSystemKeyword = AfterDoctypeSystemKeyword()
    static let BeforeDoctypeSystemIdentifier = BeforeDoctypeSystemIdentifier()
    static let DoctypeSystemIdentifier_doubleQuoted = DoctypeSystemIdentifier_doubleQuoted()
    static let DoctypeSystemIdentifier_singleQuoted = DoctypeSystemIdentifier_singleQuoted()
    static let AfterDoctypeSystemIdentifier = AfterDoctypeSystemIdentifier()
    static let BogusDoctype = BogusDoctype()
    static let CdataSection = CdataSection()

    public func toString(): String {
        match {
            case this is html4cj.Data => "Data"
            case this is html4cj.CharacterReferenceInData => "CharacterReferenceInData"
            case this is html4cj.Rcdata => "Rcdata"
            case this is html4cj.CharacterReferenceInRcdata => "CharacterReferenceInRcdata"
            case this is html4cj.Rawtext => "Rawtext"
            case this is html4cj.ScriptData => "ScriptData"
            case this is html4cj.PLAINTEXT => "PLAINTEXT"
            case this is html4cj.TagOpen => "TagOpen"
            case this is html4cj.EndTagOpen => "EndTagOpen"
            case this is html4cj.TagName => "TagName"
            case this is html4cj.RcdataLessthanSign => "RcdataLessthanSign"
            case this is html4cj.RCDATAEndTagOpen => "RCDATAEndTagOpen"
            case this is html4cj.RCDATAEndTagName => "RCDATAEndTagName"
            case this is html4cj.RawtextLessthanSign => "RawtextLessthanSign"
            case this is html4cj.RawtextEndTagOpen => "RawtextEndTagOpen"
            case this is html4cj.RawtextEndTagName => "RawtextEndTagName"
            case this is html4cj.ScriptDataLessthanSign => "ScriptDataLessthanSign"
            case this is html4cj.ScriptDataEndTagOpen => "ScriptDataEndTagOpen"
            case this is html4cj.ScriptDataEndTagName => "ScriptDataEndTagName"
            case this is html4cj.ScriptDataEscapeStart => "ScriptDataEscapeStart"
            case this is html4cj.ScriptDataEscapeStartDash => "ScriptDataEscapeStartDash"
            case this is html4cj.ScriptDataEscaped => "ScriptDataEscaped"
            case this is html4cj.ScriptDataEscapedDash => "ScriptDataEscapedDash"
            case this is html4cj.ScriptDataEscapedDashDash => "ScriptDataEscapedDashDash"
            case this is html4cj.ScriptDataEscapedLessthanSign => "ScriptDataEscapedLessthanSign"
            case this is html4cj.ScriptDataEscapedEndTagOpen => "ScriptDataEscapedEndTagOpen"
            case this is html4cj.ScriptDataEscapedEndTagName => "ScriptDataEscapedEndTagName"
            case this is html4cj.ScriptDataDoubleEscapeStart => "ScriptDataDoubleEscapeStart"
            case this is html4cj.ScriptDataDoubleEscaped => "ScriptDataDoubleEscaped"
            case this is html4cj.ScriptDataDoubleEscapedDash => "ScriptDataDoubleEscapedDash"
            case this is html4cj.ScriptDataDoubleEscapedDashDash => "ScriptDataDoubleEscapedDashDash"
            case this is html4cj.ScriptDataDoubleEscapedLessthanSign => "ScriptDataDoubleEscapedLessthanSign"
            case this is html4cj.ScriptDataDoubleEscapeEnd => "ScriptDataDoubleEscapeEnd"
            case this is html4cj.BeforeAttributeName => "BeforeAttributeName"
            case this is html4cj.AttributeName => "AttributeName"
            case _ => toStringOtherCase()
        }
    }
    private func toStringOtherCase(): String {
        match {
            case this is html4cj.AfterAttributeName => "AfterAttributeName"
            case this is html4cj.BeforeAttributeValue => "BeforeAttributeValue"
            case this is html4cj.AttributeValue_doubleQuoted => "AttributeValue_doubleQuoted"
            case this is html4cj.AttributeValue_singleQuoted => "AttributeValue_singleQuoted"
            case this is html4cj.AttributeValue_unquoted => "AttributeValue_unquoted"
            case this is html4cj.AfterAttributeValue_quoted => "AfterAttributeValue_quoted"
            case this is html4cj.SelfClosingStartTag => "SelfClosingStartTag"
            case this is html4cj.BogusComment => "BogusComment"
            case this is html4cj.MarkupDeclarationOpen => "MarkupDeclarationOpen"
            case this is html4cj.CommentStart => "CommentStart"
            case this is html4cj.CommentStartDash => "CommentStartDash"
            case this is html4cj.CommentState => "CommentState"
            case this is html4cj.CommentEndDash => "CommentEndDash"
            case this is html4cj.CommentEnd => "CommentEnd"
            case this is html4cj.CommentEndBang => "CommentEndBang"
            case this is html4cj.DoctypeState => "Doctype"
            case this is html4cj.BeforeDoctypeName => "BeforeDoctypeName"
            case this is html4cj.DoctypeName => "DoctypeName"
            case this is html4cj.AfterDoctypeName => "AfterDoctypeName"
            case this is html4cj.AfterDoctypePublicKeyword => "AfterDoctypePublicKeyword"
            case this is html4cj.BeforeDoctypePublicIdentifier => "BeforeDoctypePublicIdentifier"
            case this is html4cj.DoctypePublicIdentifier_doubleQuoted => "DoctypePublicIdentifier_doubleQuoted"
            case this is html4cj.DoctypePublicIdentifier_singleQuoted => "DoctypePublicIdentifier_singleQuoted"
            case this is html4cj.AfterDoctypePublicIdentifier => "AfterDoctypePublicIdentifier"
            case this is html4cj.BetweenDoctypePublicAndSystemIdentifiers => "BetweenDoctypePublicAndSystemIdentifiers"
            case this is html4cj.AfterDoctypeSystemKeyword => "AfterDoctypeSystemKeyword"
            case this is html4cj.BeforeDoctypeSystemIdentifier => "BeforeDoctypeSystemIdentifier"
            case this is html4cj.DoctypeSystemIdentifier_doubleQuoted => "DoctypeSystemIdentifier_doubleQuoted"
            case this is html4cj.DoctypeSystemIdentifier_singleQuoted => "DoctypeSystemIdentifier_singleQuoted"
            case this is html4cj.AfterDoctypeSystemIdentifier => "AfterDoctypeSystemIdentifier"
            case this is html4cj.BogusDoctype => "BogusDoctype"
            case this is html4cj.CdataSection => "CdataSection"
            case _ => throw ParseException("Not supported type")
        }
    }

    protected open func read(tker: Tokeniser, r: CharacterReader): Unit

    /*
     * Handles RawtextEndTagName, ScriptDataEndTagName, and ScriptDataEscapedEndTagName. Same body impl, just
     * different else exit transitions.
     */
    protected static func handleDataEndTag(tker: Tokeniser, r: CharacterReader, elseTransition: TokeniserState): Unit {
        if (r.matchesLetter()) {
            let name: String = r.consumeLetterSequence()
            tker.tagPending.appendTagName(name)
            tker.dataBuffer.append(name)
            return
        }

        var needsExitTransition: Bool = false
        var doChar: Bool = false
        if (tker.isAppropriateEndTagToken()) {
            if (!r.isEmpty()) {
                doChar = true
            }
        }
        if (doChar) {
            let c: Char = r.consume()
            match (c) {
                case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeAttributeName)
                case '/' => tker.transition(SelfClosingStartTag)
                case '>' =>
                    tker.emitTagPending()
                    tker.transition(Data)
                case _ =>
                    tker.dataBuffer.append(c)
                    needsExitTransition = true
            }
        } else {
            needsExitTransition = true
        }

        if (needsExitTransition) {
            tker.emit("</")
            tker.emit(tker.dataBuffer)
            tker.transition(elseTransition)
        }
    }

    protected static func readRawData(
        tker: Tokeniser,
        r: CharacterReader,
        current: TokeniserState,
        advance: TokeniserState
    ): Unit {
        match (r.current()) {
            case '<' => tker.advanceTransition(advance)
            case v where v == nullChar =>
                tker.error(current)
                r.advance()
                tker.emit(replacementChar)
            case v where v == eof => tker.emit(EOFToken())
            case _ =>
                let data: String = r.consumeRawData()
                tker.emit(data)
        }
    }

    protected static func readCharRef(tker: Tokeniser, advance: TokeniserState): Unit {
        let c = tker.consumeCharacterReference(None, false)
        if (c == None) {
            tker.emit('&')
        } else {
            tker.emit(c())
        }
        tker.transition(advance)
    }

    protected static func readEndTag(tker: Tokeniser, r: CharacterReader, a: TokeniserState, b: TokeniserState): Unit {
        if (r.matchesAsciiAlpha()) {
            tker.createTagPending(false)
            tker.transition(a)
        } else {
            tker.emit("</")
            tker.transition(b)
        }
    }

    protected static func handleDataDoubleEscapeTag(
        tker: Tokeniser,
        r: CharacterReader,
        primary: TokeniserState,
        fallback: TokeniserState
    ): Unit {
        if (r.matchesLetter()) {
            let name: String = r.consumeLetterSequence()
            tker.dataBuffer.append(name)
            tker.emit(name)
            return
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' | '/' | '>' =>
                if (tker.dataBuffer.toString().equals("script")) {
                    tker.transition(primary)
                } else {
                    tker.transition(fallback)
                }
                tker.emit(c)
            case _ =>
                r.unconsume()
                tker.transition(fallback)
        }
    }
}

class Data <: TokeniserState {
    // in data state, gather characters until a character reference or tag is found
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '&' => tker.advanceTransition(CharacterReferenceInData)
            case '<' => tker.advanceTransition(TagOpen)
            case v where v == nullChar =>
                tker.error(this) // NOT replacement character (oddly?)
                tker.emit(r.consume())
            case v where v == eof => tker.emit(EOFToken())
            case _ =>
                let data = r.consumeData()
                tker.emit(data)
        }
    }
}
class CharacterReferenceInData <: TokeniserState {
    // from & in data
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        r
        readCharRef(tker, Data)
    }
}
class Rcdata <: TokeniserState {
    // handles data in title, textarea etc
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '&' => tker.advanceTransition(CharacterReferenceInRcdata)
            case '<' => tker.advanceTransition(RcdataLessthanSign)
            case v where v == nullChar =>
                tker.error(this)
                r.advance()
                tker.emit(replacementChar)
            case v where v == eof => tker.emit(EOFToken())
            case _ =>
                let data = r.consumeData()
                tker.emit(data)
        }
    }
}
class CharacterReferenceInRcdata <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        r
        readCharRef(tker, Rcdata)
    }
}
class Rawtext <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        readRawData(tker, r, this, RawtextLessthanSign)
    }
}
class ScriptData <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        readRawData(tker, r, this, ScriptDataLessthanSign)
    }
}
class PLAINTEXT <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case v where v == nullChar =>
                tker.error(this)
                r.advance()
                tker.emit(replacementChar)
            case v where v == eof => tker.emit(EOFToken())
            case _ =>
                let data = r.consumeTo(nullChar)
                tker.emit(data)
        }
    }
}
class TagOpen <: TokeniserState {
    // from < in data
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '!' => tker.advanceTransition(MarkupDeclarationOpen)
            case '/' => tker.advanceTransition(EndTagOpen)
            case '?' =>
                tker.createBogusCommentPending()
                tker.transition(BogusComment)
            case _ =>
                if (r.matchesAsciiAlpha()) {
                    tker.createTagPending(true)
                    tker.transition(TagName)
                } else {
                    tker.error(this)
                    tker.emit('<') // char that got us here
                    tker.transition(Data)
                }
        }
    }
}
class EndTagOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            tker.eofError(this)
            tker.emit("</")
            tker.transition(Data)
        } else if (r.matchesAsciiAlpha()) {
            tker.createTagPending(false)
            tker.transition(TagName)
        } else if (r.matches('>')) {
            tker.error(this)
            tker.advanceTransition(Data)
        } else {
            tker.error(this)
            tker.createBogusCommentPending()
            tker.commentPending.append('/') // push the / back on that got us here
            tker.transition(BogusComment)
        }
    }
}
class TagName <: TokeniserState {
    // from < or </ in data, will have start or end tag pending
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        // previous TagOpen state did NOT consume, will have a letter char in current
        let tagName = r.consumeTagName()
        tker.tagPending.appendTagName(tagName)

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeAttributeName)
            case '/' => tker.transition(SelfClosingStartTag)
            case '<' =>
                // NOTE=> out of spec, but clear author intent
                r.unconsume()
                tker.error(this)

                // intended fall through to next >
                tker.emitTagPending()
                tker.transition(Data)
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == nullChar => // replacement
                tker.tagPending.appendTagName(replacementStr)
            case v where v == eof =>
                // should emit pending tag?
                tker.eofError(this)
                tker.transition(Data)
            case _ => // buffer underrun
                tker.tagPending.appendTagName(c)
        }
    }
}
class RcdataLessthanSign <: TokeniserState {
    // from < in rcdata
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        var isEmit: Int64 = 0
        if (r.matches('/')) {
            tker.createTempBuffer()
            tker.advanceTransition(RCDATAEndTagOpen)
            isEmit = 1
        } else if (r.matchesAsciiAlpha()) {
            if (tker.appropriateEndTagName() != None) {
                if (!r.containsIgnoreCase(tker.appropriateEndTagSeq())) {
                    isEmit = 2
                }
            }
        }
        if (isEmit == 2) {
            // diverge from spec: got a start tag, but there's no appropriate end tag (</title>), 
            // so rather than consuming to EOF break out here
            tker.tagPending = tker.createTagPending(false).name(tker.appropriateEndTagName()())
            tker.emitTagPending()
            tker.transition(TagOpen) // straight into TagOpen, as we came from < and looks like we're on a start tag
        } else if (isEmit == 0) {
            tker.emit("<")
            tker.transition(Rcdata)
        }
    }
}
class RCDATAEndTagOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            tker.createTagPending(false)
            tker.tagPending.appendTagName(r.current())
            tker.dataBuffer.append(r.current())
            tker.advanceTransition(RCDATAEndTagName)
        } else {
            tker.emit("</")
            tker.transition(Rcdata)
        }
    }
}
class RCDATAEndTagName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            let name = r.consumeLetterSequence()
            tker.tagPending.appendTagName(name)
            tker.dataBuffer.append(name)
            return
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' =>
                if (tker.isAppropriateEndTagToken()) {
                    tker.transition(BeforeAttributeName)
                } else {
                    anythingElse(tker, r)
                }
            case '/' =>
                if (tker.isAppropriateEndTagToken()) {
                    tker.transition(SelfClosingStartTag)
                } else {
                    anythingElse(tker, r)
                }
            case '>' =>
                if (tker.isAppropriateEndTagToken()) {
                    tker.emitTagPending()
                    tker.transition(Data)
                } else {
                    anythingElse(tker, r)
                }
            case _ => anythingElse(tker, r)
        }
    }
    private func anythingElse(tker: Tokeniser, r: CharacterReader) {
        tker.emit("</")
        tker.emit(tker.dataBuffer)
        r.unconsume()
        tker.transition(Rcdata)
    }
}
class RawtextLessthanSign <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('/')) {
            tker.createTempBuffer()
            tker.advanceTransition(RawtextEndTagOpen)
        } else {
            tker.emit('<')
            tker.transition(Rawtext)
        }
    }
}
class RawtextEndTagOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        readEndTag(tker, r, RawtextEndTagName, Rawtext)
    }
}
class RawtextEndTagName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(tker, r, Rawtext)
    }
}
class ScriptDataLessthanSign <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '/' =>
                tker.createTempBuffer()
                tker.transition(ScriptDataEndTagOpen)
            case '!' =>
                tker.emit("<!")
                tker.transition(ScriptDataEscapeStart)
            case v where v == eof =>
                tker.emit("<")
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                tker.emit("<")
                r.unconsume()
                tker.transition(ScriptData)
        }
    }
}
class ScriptDataEndTagOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        readEndTag(tker, r, ScriptDataEndTagName, ScriptData)
    }
}
class ScriptDataEndTagName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(tker, r, ScriptData)
    }
}
class ScriptDataEscapeStart <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('-')) {
            tker.emit('-')
            tker.advanceTransition(ScriptDataEscapeStartDash)
        } else {
            tker.transition(ScriptData)
        }
    }
}
class ScriptDataEscapeStartDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('-')) {
            tker.emit('-')
            tker.advanceTransition(ScriptDataEscapedDashDash)
        } else {
            tker.transition(ScriptData)
        }
    }
}
class ScriptDataEscaped <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            tker.eofError(this)
            tker.transition(Data)
            return
        }
        let c = r.current()
        match (c) {
            case '-' =>
                tker.emit('-')
                tker.advanceTransition(ScriptDataEscapedDash)
            case '<' => tker.advanceTransition(ScriptDataEscapedLessthanSign)
            case v where v == nullChar =>
                tker.error(this)
                r.advance()
                tker.emit(replacementChar)
            case _ =>
                let data = r.consumeToAny('-', '<', nullChar)
                tker.emit(data)
        }
    }
}
class ScriptDataEscapedDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            tker.eofError(this)
            tker.transition(Data)
            return
        }
        let c = r.consume()
        match (c) {
            case '-' =>
                tker.emit(c)
                tker.transition(ScriptDataEscapedDashDash)
            case '<' => tker.transition(ScriptDataEscapedLessthanSign)
            case v where v == nullChar =>
                tker.error(this)
                tker.emit(replacementChar)
                tker.transition(ScriptDataEscaped)
            case _ =>
                tker.emit(c)
                tker.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedDashDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            tker.eofError(this)
            tker.transition(Data)
            return
        }
        let c = r.consume()
        match (c) {
            case '-' => tker.emit(c)
            case '<' => tker.transition(ScriptDataEscapedLessthanSign)
            case '>' =>
                tker.emit(c)
                tker.transition(ScriptData)
            case v where v == nullChar =>
                tker.error(this)
                tker.emit(replacementChar)
                tker.transition(ScriptDataEscaped)
            case _ =>
                tker.emit(c)
                tker.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedLessthanSign <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            tker.createTempBuffer()
            tker.dataBuffer.append(r.current())
            tker.emit("<")
            tker.emit(r.current())
            tker.advanceTransition(ScriptDataDoubleEscapeStart)
        } else if (r.matches('/')) {
            tker.createTempBuffer()
            tker.advanceTransition(ScriptDataEscapedEndTagOpen)
        } else {
            tker.emit('<')
            tker.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedEndTagOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            tker.createTagPending(false)
            tker.tagPending.appendTagName(r.current())
            tker.dataBuffer.append(r.current())
            tker.advanceTransition(ScriptDataEscapedEndTagName)
        } else {
            tker.emit("</")
            tker.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedEndTagName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(tker, r, ScriptDataEscaped)
    }
}
class ScriptDataDoubleEscapeStart <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        handleDataDoubleEscapeTag(tker, r, ScriptDataDoubleEscaped, ScriptDataEscaped)
    }
}
class ScriptDataDoubleEscaped <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.current()
        match (c) {
            case '-' =>
                tker.emit(c)
                tker.advanceTransition(ScriptDataDoubleEscapedDash)
            case '<' =>
                tker.emit(c)
                tker.advanceTransition(ScriptDataDoubleEscapedLessthanSign)
            case v where v == nullChar =>
                tker.error(this)
                r.advance()
                tker.emit(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                let data = r.consumeToAny('-', '<', nullChar)
                tker.emit(data)
        }
    }
}
class ScriptDataDoubleEscapedDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' =>
                tker.emit(c)
                tker.transition(ScriptDataDoubleEscapedDashDash)
            case '<' =>
                tker.emit(c)
                tker.transition(ScriptDataDoubleEscapedLessthanSign)
            case v where v == nullChar =>
                tker.error(this)
                tker.emit(replacementChar)
                tker.transition(ScriptDataDoubleEscaped)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                tker.emit(c)
                tker.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapedDashDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => tker.emit(c)
            case '<' =>
                tker.emit(c)
                tker.transition(ScriptDataDoubleEscapedLessthanSign)
            case '>' =>
                tker.emit(c)
                tker.transition(ScriptData)
            case v where v == nullChar =>
                tker.error(this)
                tker.emit(replacementChar)
                tker.transition(ScriptDataDoubleEscaped)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                tker.emit(c)
                tker.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapedLessthanSign <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('/')) {
            tker.emit('/')
            tker.createTempBuffer()
            tker.advanceTransition(ScriptDataDoubleEscapeEnd)
        } else {
            tker.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapeEnd <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        handleDataDoubleEscapeTag(tker, r, ScriptDataEscaped, ScriptDataDoubleEscaped)
    }
}
class BeforeAttributeName <: TokeniserState {
    // from tagname <xxx
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore whitespace
            case '/' => tker.transition(SelfClosingStartTag)
            case '<' =>
                // NOTE=> out of spec, but clear (spec has this as a part of the attribute name)
                r.unconsume()
                tker.error(this)

                // intended fall through as if >
                tker.emitTagPending()
                tker.transition(Data)
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == nullChar =>
                r.unconsume()
                tker.error(this)
                tker.tagPending.newAttribute()
                tker.transition(AttributeName)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case '"' | '\'' | '=' =>
                tker.error(this)
                tker.tagPending.newAttribute()
                tker.tagPending.appendAttributeName(c)
                tker.transition(AttributeName)
            case _ =>
                // A-Z, anything else
                tker.tagPending.newAttribute()
                r.unconsume()
                tker.transition(AttributeName)
        }
    }
}
class AttributeName <: TokeniserState {
    // from before attribute name
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let name = r.consumeToAnySorted(attributeNameCharsSorted) // spec deviate - consume and emit nulls in one hit vs stepping
        tker.tagPending.appendAttributeName(name)

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(AfterAttributeName)
            case '/' => tker.transition(SelfClosingStartTag)
            case '=' => tker.transition(BeforeAttributeValue)
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case '"' | '\'' | '<' =>
                tker.error(this)
                tker.tagPending.appendAttributeName(c)
            case _ => // buffer underrun
                tker.tagPending.appendAttributeName(c)
        }
    }
}
class AfterAttributeName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore
            case '/' => tker.transition(SelfClosingStartTag)
            case '=' => tker.transition(BeforeAttributeValue)
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == nullChar =>
                tker.error(this)
                tker.tagPending.appendAttributeName(replacementChar)
                tker.transition(AttributeName)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case '"' | '\'' | '<' =>
                tker.error(this)
                tker.tagPending.newAttribute()
                tker.tagPending.appendAttributeName(c)
                tker.transition(AttributeName)
            case _ =>
                // A-Z, anything else
                tker.tagPending.newAttribute()
                r.unconsume()
                tker.transition(AttributeName)
        }
    }
}
class BeforeAttributeValue <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore
            case '"' => tker.transition(AttributeValue_doubleQuoted)
            case '&' =>
                r.unconsume()
                tker.transition(AttributeValue_unquoted)
            case '\'' => tker.transition(AttributeValue_singleQuoted)
            case v where v == nullChar =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(replacementChar)
                tker.transition(AttributeValue_unquoted)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitTagPending()
                tker.transition(Data)
            case '>' =>
                tker.error(this)
                tker.emitTagPending()
                tker.transition(Data)
            case '<' | '=' | '`' =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(c)
                tker.transition(AttributeValue_unquoted)
            case _ =>
                r.unconsume()
                tker.transition(AttributeValue_unquoted)
        }
    }
}
class AttributeValue_doubleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeAttributeQuoted(false)
        if (value.size > 0) {
            tker.tagPending.appendAttributeValue(value)
        } else {
            tker.tagPending.setEmptyAttributeValue()
        }

        let c = r.consume()
        match (c) {
            case '"' => tker.transition(AfterAttributeValue_quoted)
            case '&' =>
                let ref = tker.consumeCharacterReference('"', true)
                if (ref != None) {
                    tker.tagPending.appendAttributeValue(ref())
                } else {
                    tker.tagPending.appendAttributeValue('&')
                }
            case v where v == nullChar =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ => // hit end of buffer in first read, still in attribute
                tker.tagPending.appendAttributeValue(c)
        }
    }
}
class AttributeValue_singleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeAttributeQuoted(true)
        if (value.size > 0) {
            tker.tagPending.appendAttributeValue(value)
        } else {
            tker.tagPending.setEmptyAttributeValue()
        }

        let c = r.consume()
        match (c) {
            case '\'' => tker.transition(AfterAttributeValue_quoted)
            case '&' =>
                let ref = tker.consumeCharacterReference('\'', true)
                if (ref != None) {
                    tker.tagPending.appendAttributeValue(ref())
                } else {
                    tker.tagPending.appendAttributeValue('&')
                }
            case v where v == nullChar =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ => // hit end of buffer in first read, still in attribute
                tker.tagPending.appendAttributeValue(c)
        }
    }
}
class AttributeValue_unquoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeToAnySorted(attributeValueUnquoted)
        if (value.size > 0) {
            tker.tagPending.appendAttributeValue(value)
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeAttributeName)
            case '&' =>
                let ref = tker.consumeCharacterReference('>', true)
                if (ref != None) {
                    tker.tagPending.appendAttributeValue(ref())
                } else {
                    tker.tagPending.appendAttributeValue('&')
                }
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == nullChar =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case '"' | '\'' | '<' | '=' | '`' =>
                tker.error(this)
                tker.tagPending.appendAttributeValue(c)
            case _ => // hit end of buffer in first read, still in attribute
                tker.tagPending.appendAttributeValue(c)
        }
    }
}

// CharacterReferenceInAttributeValue state handled inline
class AfterAttributeValue_quoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeAttributeName)
            case '/' => tker.transition(SelfClosingStartTag)
            case '>' =>
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                r.unconsume()
                tker.error(this)
                tker.transition(BeforeAttributeName)
        }
    }
}
class SelfClosingStartTag <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                tker.tagPending.selfClosing = true
                tker.emitTagPending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.transition(Data)
            case _ =>
                r.unconsume()
                tker.error(this)
                tker.transition(BeforeAttributeName)
        }
    }
}
class BogusComment <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        tker.commentPending.append(r.consumeTo('>'))
        let next = r.current()
        if (next == '>' || next == eof) {
            r.consume()
            tker.emitCommentPending()
            tker.transition(Data)
        }
    }
}
class MarkupDeclarationOpen <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchConsume("--")) {
            tker.createCommentPending()
            tker.transition(CommentStart)
        } else if (r.matchConsumeIgnoreCase("DOCTYPE")) {
            tker.transition(Doctype)
        } else if (r.matchConsume("[CDATA[")) {
            tker.createTempBuffer()
            tker.transition(CdataSection)
        } else {
            tker.error(this)
            tker.createBogusCommentPending()
            tker.transition(BogusComment)
        }
    }
}
class CommentStart <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => tker.transition(CommentStartDash)
            case v where v == nullChar =>
                tker.error(this)
                tker.commentPending.append(replacementChar)
                tker.transition(CommentState)
            case '>' =>
                tker.error(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ =>
                r.unconsume()
                tker.transition(CommentState)
        }
    }
}
class CommentStartDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => tker.transition(CommentEnd)
            case v where v == nullChar =>
                tker.error(this)
                tker.commentPending.append(replacementChar)
                tker.transition(CommentState)
            case '>' =>
                tker.error(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ =>
                tker.commentPending.append(c)
                tker.transition(CommentState)
        }
    }
}
class CommentState <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.current()
        match (c) {
            case '-' => tker.advanceTransition(CommentEndDash)
            case v where v == nullChar =>
                tker.error(this)
                r.advance()
                tker.commentPending.append(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ => tker.commentPending.append(r.consumeToAny(['-', nullChar]))
        }
    }
}
class CommentEndDash <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => tker.transition(CommentEnd)
            case v where v == nullChar =>
                tker.error(this)
                tker.commentPending.append('-').append(replacementChar)
                tker.transition(CommentState)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ =>
                tker.commentPending.append('-').append(c)
                tker.transition(CommentState)
        }
    }
}
class CommentEnd <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                tker.emitCommentPending()
                tker.transition(Data)
            case v where v == nullChar =>
                tker.error(this)
                tker.commentPending.append("--").append(replacementChar)
                tker.transition(CommentState)
            case '!' => tker.transition(CommentEndBang)
            case '-' => tker.commentPending.append('-')
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ =>
                tker.commentPending.append("--").append(c)
                tker.transition(CommentState)
        }
    }
}
class CommentEndBang <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' =>
                tker.commentPending.append("--!")
                tker.transition(CommentEndDash)
            case '>' =>
                tker.emitCommentPending()
                tker.transition(Data)
            case v where v == nullChar =>
                tker.error(this)
                tker.commentPending.append("--!").append(replacementChar)
                tker.transition(CommentState)
            case v where v == eof =>
                tker.eofError(this)
                tker.emitCommentPending()
                tker.transition(Data)
            case _ =>
                tker.commentPending.append("--!").append(c)
                tker.transition(CommentState)
        }
    }
}
class DoctypeState <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeDoctypeName)
            case v where v == eof =>
                tker.eofError(this)

                // note: fall through to > case
                tker.error(this)
                tker.createDoctypePending()
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case '>' =>
                // catch invalid <!DOCTYPE>
                tker.error(this)
                tker.createDoctypePending()
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.transition(BeforeDoctypeName)
        }
    }
}
class BeforeDoctypeName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            tker.createDoctypePending()
            tker.transition(DoctypeName)
            return
        }
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore whitespace
            case v where v == nullChar =>
                tker.error(this)
                tker.createDoctypePending()
                tker.doctypePending.name.append(replacementChar)
                tker.transition(DoctypeName)
            case v where v == eof =>
                tker.eofError(this)
                tker.createDoctypePending()
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.createDoctypePending()
                tker.doctypePending.name.append(c)
                tker.transition(DoctypeName)
        }
    }
}
class DoctypeName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesLetter()) {
            let name = r.consumeLetterSequence()
            tker.doctypePending.name.append(name)
            return
        }
        let c = r.consume()
        match (c) {
            case '>' =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(AfterDoctypeName)
            case v where v == nullChar =>
                tker.error(this)
                tker.doctypePending.name.append(replacementChar)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => tker.doctypePending.name.append(c)
        }
    }
}
class AfterDoctypeName <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            tker.eofError(this)
            tker.doctypePending.forceQuirks = true
            tker.emitDoctypePending()
            tker.transition(Data)
            return
        }
        if (r.matchesAny('\t', '\n', '\r', '\f', ' ')) {
            r.advance() // ignore whitespace
        } else if (r.matches('>')) {
            tker.emitDoctypePending()
            tker.advanceTransition(Data)
        } else if (r.matchConsumeIgnoreCase(DocumentType.PUBLIC_KEY)) {
            tker.doctypePending.pubSysKey = DocumentType.PUBLIC_KEY
            tker.transition(AfterDoctypePublicKeyword)
        } else if (r.matchConsumeIgnoreCase(DocumentType.SYSTEM_KEY)) {
            tker.doctypePending.pubSysKey = DocumentType.SYSTEM_KEY
            tker.transition(AfterDoctypeSystemKeyword)
        } else {
            tker.error(this)
            tker.doctypePending.forceQuirks = true
            tker.advanceTransition(BogusDoctype)
        }
    }
}
class AfterDoctypePublicKeyword <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeDoctypePublicIdentifier)
            case '"' =>
                tker.error(this)

                // set public id to empty string
                tker.transition(DoctypePublicIdentifier_doubleQuoted)
            case '\'' =>
                tker.error(this)

                // set public id to empty string
                tker.transition(DoctypePublicIdentifier_singleQuoted)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.transition(BogusDoctype)
        }
    }
}
class BeforeDoctypePublicIdentifier <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '"' => // set public id to empty string
                tker.transition(DoctypePublicIdentifier_doubleQuoted)
            case '\'' => // set public id to empty string
                tker.transition(DoctypePublicIdentifier_singleQuoted)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.transition(BogusDoctype)
        }
    }
}
class DoctypePublicIdentifier_doubleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '"' => tker.transition(AfterDoctypePublicIdentifier)
            case v where v == nullChar =>
                tker.error(this)
                tker.doctypePending.publicIdentifier.append(replacementChar)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => tker.doctypePending.publicIdentifier.append(c)
        }
    }
}
class DoctypePublicIdentifier_singleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\'' => tker.transition(AfterDoctypePublicIdentifier)
            case v where v == nullChar =>
                tker.error(this)
                tker.doctypePending.publicIdentifier.append(replacementChar)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => tker.doctypePending.publicIdentifier.append(c)
        }
    }
}
class AfterDoctypePublicIdentifier <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BetweenDoctypePublicAndSystemIdentifiers)
            case '>' =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case '"' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.transition(BogusDoctype)
        }
    }
}
class BetweenDoctypePublicAndSystemIdentifiers <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '>' =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case '"' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.transition(BogusDoctype)
        }
    }
}
class AfterDoctypeSystemKeyword <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => tker.transition(BeforeDoctypeSystemIdentifier)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case '"' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                tker.error(this)

                // system id empty
                tker.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
        }
    }
}
class BeforeDoctypeSystemIdentifier <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '"' => // set system id to empty string
                tker.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' => // set public id to empty string
                tker.transition(DoctypeSystemIdentifier_singleQuoted)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.transition(BogusDoctype)
        }
    }
}
class DoctypeSystemIdentifier_doubleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '"' => tker.transition(AfterDoctypeSystemIdentifier)
            case v where v == nullChar =>
                tker.error(this)
                tker.doctypePending.systemIdentifier.append(replacementChar)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => tker.doctypePending.systemIdentifier.append(c)
        }
    }
}
class DoctypeSystemIdentifier_singleQuoted <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\'' => tker.transition(AfterDoctypeSystemIdentifier)
            case v where v == nullChar =>
                tker.error(this)
                tker.doctypePending.systemIdentifier.append(replacementChar)
            case '>' =>
                tker.error(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => tker.doctypePending.systemIdentifier.append(c)
        }
    }
}
class AfterDoctypeSystemIdentifier <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '>' =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.eofError(this)
                tker.doctypePending.forceQuirks = true
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ =>
                // NOT force quirks
                tker.error(this)
                tker.transition(BogusDoctype)
        }
    }
}
class BogusDoctype <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case v where v == eof =>
                tker.emitDoctypePending()
                tker.transition(Data)
            case _ => () // ignore char
        }
    }
}
class CdataSection <: TokeniserState {
    protected func read(tker: Tokeniser, r: CharacterReader): Unit {
        let data = r.consumeTo("]]>")
        tker.dataBuffer.append(data)

        // otherwise, buffer underrun, stay in data section
        if (r.matchConsume("]]>")) {
            tker.emit(CDataToken(tker.dataBuffer.toString()))
            tker.transition(Data)
        } else if (r.isEmpty()) {
            tker.emit(CDataToken(tker.dataBuffer.toString()))
            tker.transition(Data)
        }
    }
}
