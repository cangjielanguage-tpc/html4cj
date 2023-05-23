package soup4cj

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
    static let Comment = CommentState()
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
        match (this) {
            case v: soup4cj.Data => "Data"
            case v: soup4cj.CharacterReferenceInData => "CharacterReferenceInData"
            case v: soup4cj.Rcdata => "Rcdata"
            case v: soup4cj.CharacterReferenceInRcdata => "CharacterReferenceInRcdata"
            case v: soup4cj.Rawtext => "Rawtext"
            case v: soup4cj.ScriptData => "ScriptData"
            case v: soup4cj.PLAINTEXT => "PLAINTEXT"
            case v: soup4cj.TagOpen => "TagOpen"
            case v: soup4cj.EndTagOpen => "EndTagOpen"
            case v: soup4cj.TagName => "TagName"
            case v: soup4cj.RcdataLessthanSign => "RcdataLessthanSign"
            case v: soup4cj.RCDATAEndTagOpen => "RCDATAEndTagOpen"
            case v: soup4cj.RCDATAEndTagName => "RCDATAEndTagName"
            case v: soup4cj.RawtextLessthanSign => "RawtextLessthanSign"
            case v: soup4cj.RawtextEndTagOpen => "RawtextEndTagOpen"
            case v: soup4cj.RawtextEndTagName => "RawtextEndTagName"
            case v: soup4cj.ScriptDataLessthanSign => "ScriptDataLessthanSign"
            case v: soup4cj.ScriptDataEndTagOpen => "ScriptDataEndTagOpen"
            case v: soup4cj.ScriptDataEndTagName => "ScriptDataEndTagName"
            case v: soup4cj.ScriptDataEscapeStart => "ScriptDataEscapeStart"
            case v: soup4cj.ScriptDataEscapeStartDash => "ScriptDataEscapeStartDash"
            case v: soup4cj.ScriptDataEscaped => "ScriptDataEscaped"
            case v: soup4cj.ScriptDataEscapedDash => "ScriptDataEscapedDash"
            case v: soup4cj.ScriptDataEscapedDashDash => "ScriptDataEscapedDashDash"
            case v: soup4cj.ScriptDataEscapedLessthanSign => "ScriptDataEscapedLessthanSign"
            case v: soup4cj.ScriptDataEscapedEndTagOpen => "ScriptDataEscapedEndTagOpen"
            case v: soup4cj.ScriptDataEscapedEndTagName => "ScriptDataEscapedEndTagName"
            case v: soup4cj.ScriptDataDoubleEscapeStart => "ScriptDataDoubleEscapeStart"
            case v: soup4cj.ScriptDataDoubleEscaped => "ScriptDataDoubleEscaped"
            case v: soup4cj.ScriptDataDoubleEscapedDash => "ScriptDataDoubleEscapedDash"
            case v: soup4cj.ScriptDataDoubleEscapedDashDash => "ScriptDataDoubleEscapedDashDash"
            case v: soup4cj.ScriptDataDoubleEscapedLessthanSign => "ScriptDataDoubleEscapedLessthanSign"
            case v: soup4cj.ScriptDataDoubleEscapeEnd => "ScriptDataDoubleEscapeEnd"
            case v: soup4cj.BeforeAttributeName => "BeforeAttributeName"
            case v: soup4cj.AttributeName => "AttributeName"
            case v: soup4cj.AfterAttributeName => "AfterAttributeName"
            case v: soup4cj.BeforeAttributeValue => "BeforeAttributeValue"
            case v: soup4cj.AttributeValue_doubleQuoted => "AttributeValue_doubleQuoted"
            case v: soup4cj.AttributeValue_singleQuoted => "AttributeValue_singleQuoted"
            case v: soup4cj.AttributeValue_unquoted => "AttributeValue_unquoted"
            case v: soup4cj.AfterAttributeValue_quoted => "AfterAttributeValue_quoted"
            case v: soup4cj.SelfClosingStartTag => "SelfClosingStartTag"
            case v: soup4cj.BogusComment => "BogusComment"
            case v: soup4cj.MarkupDeclarationOpen => "MarkupDeclarationOpen"
            case v: soup4cj.CommentStart => "CommentStart"
            case v: soup4cj.CommentStartDash => "CommentStartDash"
            case v: soup4cj.Comment => "CommentState"
            case v: soup4cj.CommentEndDash => "CommentEndDash"
            case v: soup4cj.CommentEnd => "CommentEnd"
            case v: soup4cj.CommentEndBang => "CommentEndBang"
            case v: soup4cj.DoctypeState => "Doctype"
            case v: soup4cj.BeforeDoctypeName => "BeforeDoctypeName"
            case v: soup4cj.DoctypeName => "DoctypeName"
            case v: soup4cj.AfterDoctypeName => "AfterDoctypeName"
            case v: soup4cj.AfterDoctypePublicKeyword => "AfterDoctypePublicKeyword"
            case v: soup4cj.BeforeDoctypePublicIdentifier => "BeforeDoctypePublicIdentifier"
            case v: soup4cj.DoctypePublicIdentifier_doubleQuoted => "DoctypePublicIdentifier_doubleQuoted"
            case v: soup4cj.DoctypePublicIdentifier_singleQuoted => "DoctypePublicIdentifier_singleQuoted"
            case v: soup4cj.AfterDoctypePublicIdentifier => "AfterDoctypePublicIdentifier"
            case v: soup4cj.BetweenDoctypePublicAndSystemIdentifiers => "BetweenDoctypePublicAndSystemIdentifiers"
            case v: soup4cj.AfterDoctypeSystemKeyword => "AfterDoctypeSystemKeyword"
            case v: soup4cj.BeforeDoctypeSystemIdentifier => "BeforeDoctypeSystemIdentifier"
            case v: soup4cj.DoctypeSystemIdentifier_doubleQuoted => "DoctypeSystemIdentifier_doubleQuoted"
            case v: soup4cj.DoctypeSystemIdentifier_singleQuoted => "DoctypeSystemIdentifier_singleQuoted"
            case v: soup4cj.AfterDoctypeSystemIdentifier => "AfterDoctypeSystemIdentifier"
            case v: soup4cj.BogusDoctype => "BogusDoctype"
            case v: soup4cj.CdataSection => "CdataSection"
            case _ => throw Exception("Not supported type")
        }
    }

    protected open func read(t: Tokeniser, r: CharacterReader): Unit

    /*
     * Handles RawtextEndTagName, ScriptDataEndTagName, and ScriptDataEscapedEndTagName. Same body impl, just
     * different else exit transitions.
     */
    protected static func handleDataEndTag(t: Tokeniser, r: CharacterReader, elseTransition: TokeniserState): Unit {
        if (r.matchesLetter()) {
            let name: String = r.consumeLetterSequence()
            t.tagPending.appendTagName(name)
            t.dataBuffer.append(name)
            return
        }

        var needsExitTransition: Bool = false
        if (t.isAppropriateEndTagToken() && !r.isEmpty()) {
            let c: Char = r.consume()
            match (c) {
                case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeAttributeName)
                case '/' => t.transition(SelfClosingStartTag)
                case '>' =>
                    t.emitTagPending()
                    t.transition(Data)
                case _ =>
                    t.dataBuffer.append(c)
                    needsExitTransition = true
            }
        } else {
            needsExitTransition = true
        }

        if (needsExitTransition) {
            t.emit("</")
            t.emit(t.dataBuffer)
            t.transition(elseTransition)
        }
    }

    protected static func readRawData(
        t: Tokeniser,
        r: CharacterReader,
        current: TokeniserState,
        advance: TokeniserState
    ): Unit {
        match (r.current()) {
            case '<' => t.advanceTransition(advance)
            case v where v == nullChar =>
                t.error(current)
                r.advance()
                t.emit(replacementChar)
            case v where v == eof => t.emit(EOFToken())
            case _ =>
                let data: String = r.consumeRawData()
                t.emit(data)
        }
    }

    protected static func readCharRef(t: Tokeniser, advance: TokeniserState): Unit {
        let c = t.consumeCharacterReference(None, false)
        if (c == None) {
            t.emit('&')
        } else {
            t.emit(c())
        }
        t.transition(advance)
    }

    protected static func readEndTag(t: Tokeniser, r: CharacterReader, a: TokeniserState, b: TokeniserState): Unit {
        if (r.matchesAsciiAlpha()) {
            t.createTagPending(false)
            t.transition(a)
        } else {
            t.emit("</")
            t.transition(b)
        }
    }

    protected static func handleDataDoubleEscapeTag(
        t: Tokeniser,
        r: CharacterReader,
        primary: TokeniserState,
        fallback: TokeniserState
    ): Unit {
        if (r.matchesLetter()) {
            let name: String = r.consumeLetterSequence()
            t.dataBuffer.append(name)
            t.emit(name)
            return
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' | '/' | '>' =>
                if (t.dataBuffer.toString().equals("script")) {
                    t.transition(primary)
                } else {
                    t.transition(fallback)
                }
                t.emit(c)
            case _ =>
                r.unconsume()
                t.transition(fallback)
        }
    }
}

class Data <: TokeniserState {
    // in data state, gather characters until a character reference or tag is found
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '&' => t.advanceTransition(CharacterReferenceInData)
            case '<' => t.advanceTransition(TagOpen)
            case v where v == nullChar =>
                t.error(this) // NOT replacement character (oddly?)
                t.emit(r.consume())
            case v where v == eof => t.emit(EOFToken())
            case _ =>
                let data = r.consumeData()
                t.emit(data)
        }
    }
}
class CharacterReferenceInData <: TokeniserState {
    // from & in data
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readCharRef(t, Data)
    }
}
class Rcdata <: TokeniserState {
    // handles data in title, textarea etc
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '&' => t.advanceTransition(CharacterReferenceInRcdata)
            case '<' => t.advanceTransition(RcdataLessthanSign)
            case v where v == nullChar =>
                t.error(this)
                r.advance()
                t.emit(replacementChar)
            case v where v == eof => t.emit(EOFToken())
            case _ =>
                let data = r.consumeData()
                t.emit(data)
        }
    }
}
class CharacterReferenceInRcdata <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readCharRef(t, Rcdata)
    }
}
class Rawtext <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readRawData(t, r, this, RawtextLessthanSign)
    }
}
class ScriptData <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readRawData(t, r, this, ScriptDataLessthanSign)
    }
}
class PLAINTEXT <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case v where v == nullChar =>
                t.error(this)
                r.advance()
                t.emit(replacementChar)
            case v where v == eof => t.emit(EOFToken())
            case _ =>
                let data = r.consumeTo(nullChar)
                t.emit(data)
        }
    }
}
class TagOpen <: TokeniserState {
    // from < in data
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        match (r.current()) {
            case '!' => t.advanceTransition(MarkupDeclarationOpen)
            case '/' => t.advanceTransition(EndTagOpen)
            case '?' =>
                t.createBogusCommentPending()
                t.transition(BogusComment)
            case _ =>
                if (r.matchesAsciiAlpha()) {
                    t.createTagPending(true)
                    t.transition(TagName)
                } else {
                    t.error(this)
                    t.emit('<') // char that got us here
                    t.transition(Data)
                }
        }
    }
}
class EndTagOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            t.eofError(this)
            t.emit("</")
            t.transition(Data)
        } else if (r.matchesAsciiAlpha()) {
            t.createTagPending(false)
            t.transition(TagName)
        } else if (r.matches('>')) {
            t.error(this)
            t.advanceTransition(Data)
        } else {
            t.error(this)
            t.createBogusCommentPending()
            t.commentPending.append('/') // push the / back on that got us here
            t.transition(BogusComment)
        }
    }
}
class TagName <: TokeniserState {
    // from < or </ in data, will have start or end tag pending
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        // previous TagOpen state did NOT consume, will have a letter char in current
        let tagName = r.consumeTagName()
        t.tagPending.appendTagName(tagName)

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeAttributeName)
            case '/' => t.transition(SelfClosingStartTag)
            case '<' =>
                // NOTE=> out of spec, but clear author intent
                r.unconsume()
                t.error(this)

                // intended fall through to next >
                t.emitTagPending()
                t.transition(Data)
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == nullChar => // replacement
                t.tagPending.appendTagName(replacementStr)
            case v where v == eof =>
                // should emit pending tag?
                t.eofError(this)
                t.transition(Data)
            case _ => // buffer underrun
                t.tagPending.appendTagName(c)
        }
    }
}
class RcdataLessthanSign <: TokeniserState {
    // from < in rcdata
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('/')) {
            t.createTempBuffer()
            t.advanceTransition(RCDATAEndTagOpen)
        } else if (r.matchesAsciiAlpha() && t.appropriateEndTagName() != None &&
            !r.containsIgnoreCase(t.appropriateEndTagSeq())) {
            // diverge from spec: got a start tag, but there's no appropriate end tag (</title>), 
            // so rather than consuming to EOF break out here
            t.tagPending = t.createTagPending(false).name(t.appropriateEndTagName()())
            t.emitTagPending()
            t.transition(TagOpen) // straight into TagOpen, as we came from < and looks like we're on a start tag
        } else {
            t.emit("<")
            t.transition(Rcdata)
        }
    }
}
class RCDATAEndTagOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            t.createTagPending(false)
            t.tagPending.appendTagName(r.current())
            t.dataBuffer.append(r.current())
            t.advanceTransition(RCDATAEndTagName)
        } else {
            t.emit("</")
            t.transition(Rcdata)
        }
    }
}
class RCDATAEndTagName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            let name = r.consumeLetterSequence()
            t.tagPending.appendTagName(name)
            t.dataBuffer.append(name)
            return
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' =>
                if (t.isAppropriateEndTagToken()) {
                    t.transition(BeforeAttributeName)
                } else {
                    anythingElse(t, r)
                }
            case '/' =>
                if (t.isAppropriateEndTagToken()) {
                    t.transition(SelfClosingStartTag)
                } else {
                    anythingElse(t, r)
                }
            case '>' =>
                if (t.isAppropriateEndTagToken()) {
                    t.emitTagPending()
                    t.transition(Data)
                } else {
                    anythingElse(t, r)
                }
            case _ => anythingElse(t, r)
        }
    }
    private func anythingElse(t: Tokeniser, r: CharacterReader) {
        t.emit("</")
        t.emit(t.dataBuffer)
        r.unconsume()
        t.transition(Rcdata)
    }
}
class RawtextLessthanSign <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('/')) {
            t.createTempBuffer()
            t.advanceTransition(RawtextEndTagOpen)
        } else {
            t.emit('<')
            t.transition(Rawtext)
        }
    }
}
class RawtextEndTagOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readEndTag(t, r, RawtextEndTagName, Rawtext)
    }
}
class RawtextEndTagName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(t, r, Rawtext)
    }
}
class ScriptDataLessthanSign <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '/' =>
                t.createTempBuffer()
                t.transition(ScriptDataEndTagOpen)
            case '!' =>
                t.emit("<!")
                t.transition(ScriptDataEscapeStart)
            case v where v == eof =>
                t.emit("<")
                t.eofError(this)
                t.transition(Data)
            case _ =>
                t.emit("<")
                r.unconsume()
                t.transition(ScriptData)
        }
    }
}
class ScriptDataEndTagOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        readEndTag(t, r, ScriptDataEndTagName, ScriptData)
    }
}
class ScriptDataEndTagName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(t, r, ScriptData)
    }
}
class ScriptDataEscapeStart <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('-')) {
            t.emit('-')
            t.advanceTransition(ScriptDataEscapeStartDash)
        } else {
            t.transition(ScriptData)
        }
    }
}
class ScriptDataEscapeStartDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('-')) {
            t.emit('-')
            t.advanceTransition(ScriptDataEscapedDashDash)
        } else {
            t.transition(ScriptData)
        }
    }
}
class ScriptDataEscaped <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            t.eofError(this)
            t.transition(Data)
            return
        }
        let c = r.current()
        match (c) {
            case '-' =>
                t.emit('-')
                t.advanceTransition(ScriptDataEscapedDash)
            case '<' => t.advanceTransition(ScriptDataEscapedLessthanSign)
            case v where v == nullChar =>
                t.error(this)
                r.advance()
                t.emit(replacementChar)
            case _ =>
                let data = r.consumeToAny('-', '<', nullChar)
                t.emit(data)
        }
    }
}
class ScriptDataEscapedDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            t.eofError(this)
            t.transition(Data)
            return
        }
        let c = r.consume()
        match (c) {
            case '-' =>
                t.emit(c)
                t.transition(ScriptDataEscapedDashDash)
            case '<' => t.transition(ScriptDataEscapedLessthanSign)
            case v where v == nullChar =>
                t.error(this)
                t.emit(replacementChar)
                t.transition(ScriptDataEscaped)
            case _ =>
                t.emit(c)
                t.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedDashDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            t.eofError(this)
            t.transition(Data)
            return
        }
        let c = r.consume()
        match (c) {
            case '-' => t.emit(c)
            case '<' => t.transition(ScriptDataEscapedLessthanSign)
            case '>' =>
                t.emit(c)
                t.transition(ScriptData)
            case v where v == nullChar =>
                t.error(this)
                t.emit(replacementChar)
                t.transition(ScriptDataEscaped)
            case _ =>
                t.emit(c)
                t.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedLessthanSign <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            t.createTempBuffer()
            t.dataBuffer.append(r.current())
            t.emit("<")
            t.emit(r.current())
            t.advanceTransition(ScriptDataDoubleEscapeStart)
        } else if (r.matches('/')) {
            t.createTempBuffer()
            t.advanceTransition(ScriptDataEscapedEndTagOpen)
        } else {
            t.emit('<')
            t.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedEndTagOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            t.createTagPending(false)
            t.tagPending.appendTagName(r.current())
            t.dataBuffer.append(r.current())
            t.advanceTransition(ScriptDataEscapedEndTagName)
        } else {
            t.emit("</")
            t.transition(ScriptDataEscaped)
        }
    }
}
class ScriptDataEscapedEndTagName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        handleDataEndTag(t, r, ScriptDataEscaped)
    }
}
class ScriptDataDoubleEscapeStart <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        handleDataDoubleEscapeTag(t, r, ScriptDataDoubleEscaped, ScriptDataEscaped)
    }
}
class ScriptDataDoubleEscaped <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.current()
        match (c) {
            case '-' =>
                t.emit(c)
                t.advanceTransition(ScriptDataDoubleEscapedDash)
            case '<' =>
                t.emit(c)
                t.advanceTransition(ScriptDataDoubleEscapedLessthanSign)
            case v where v == nullChar =>
                t.error(this)
                r.advance()
                t.emit(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ =>
                let data = r.consumeToAny('-', '<', nullChar)
                t.emit(data)
        }
    }
}
class ScriptDataDoubleEscapedDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' =>
                t.emit(c)
                t.transition(ScriptDataDoubleEscapedDashDash)
            case '<' =>
                t.emit(c)
                t.transition(ScriptDataDoubleEscapedLessthanSign)
            case v where v == nullChar =>
                t.error(this)
                t.emit(replacementChar)
                t.transition(ScriptDataDoubleEscaped)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ =>
                t.emit(c)
                t.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapedDashDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => t.emit(c)
            case '<' =>
                t.emit(c)
                t.transition(ScriptDataDoubleEscapedLessthanSign)
            case '>' =>
                t.emit(c)
                t.transition(ScriptData)
            case v where v == nullChar =>
                t.error(this)
                t.emit(replacementChar)
                t.transition(ScriptDataDoubleEscaped)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ =>
                t.emit(c)
                t.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapedLessthanSign <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matches('/')) {
            t.emit('/')
            t.createTempBuffer()
            t.advanceTransition(ScriptDataDoubleEscapeEnd)
        } else {
            t.transition(ScriptDataDoubleEscaped)
        }
    }
}
class ScriptDataDoubleEscapeEnd <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        handleDataDoubleEscapeTag(t, r, ScriptDataEscaped, ScriptDataDoubleEscaped)
    }
}
class BeforeAttributeName <: TokeniserState {
    // from tagname <xxx
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore whitespace
            case '/' => t.transition(SelfClosingStartTag)
            case '<' =>
                // NOTE=> out of spec, but clear (spec has this as a part of the attribute name)
                r.unconsume()
                t.error(this)

                // intended fall through as if >
                t.emitTagPending()
                t.transition(Data)
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == nullChar =>
                r.unconsume()
                t.error(this)
                t.tagPending.newAttribute()
                t.transition(AttributeName)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case '"' | '\'' | '=' =>
                t.error(this)
                t.tagPending.newAttribute()
                t.tagPending.appendAttributeName(c)
                t.transition(AttributeName)
            case _ =>
                // A-Z, anything else
                t.tagPending.newAttribute()
                r.unconsume()
                t.transition(AttributeName)
        }
    }
}
class AttributeName <: TokeniserState {
    // from before attribute name
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let name = r.consumeToAnySorted(attributeNameCharsSorted) // spec deviate - consume and emit nulls in one hit vs stepping
        t.tagPending.appendAttributeName(name)

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(AfterAttributeName)
            case '/' => t.transition(SelfClosingStartTag)
            case '=' => t.transition(BeforeAttributeValue)
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case '"' | '\'' | '<' =>
                t.error(this)
                t.tagPending.appendAttributeName(c)
            case _ => // buffer underrun
                t.tagPending.appendAttributeName(c)
        }
    }
}
class AfterAttributeName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore
            case '/' => t.transition(SelfClosingStartTag)
            case '=' => t.transition(BeforeAttributeValue)
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == nullChar =>
                t.error(this)
                t.tagPending.appendAttributeName(replacementChar)
                t.transition(AttributeName)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case '"' | '\'' | '<' =>
                t.error(this)
                t.tagPending.newAttribute()
                t.tagPending.appendAttributeName(c)
                t.transition(AttributeName)
            case _ =>
                // A-Z, anything else
                t.tagPending.newAttribute()
                r.unconsume()
                t.transition(AttributeName)
        }
    }
}
class BeforeAttributeValue <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore
            case '"' => t.transition(AttributeValue_doubleQuoted)
            case '&' =>
                r.unconsume()
                t.transition(AttributeValue_unquoted)
            case '\'' => t.transition(AttributeValue_singleQuoted)
            case v where v == nullChar =>
                t.error(this)
                t.tagPending.appendAttributeValue(replacementChar)
                t.transition(AttributeValue_unquoted)
            case v where v == eof =>
                t.eofError(this)
                t.emitTagPending()
                t.transition(Data)
            case '>' =>
                t.error(this)
                t.emitTagPending()
                t.transition(Data)
            case '<' | '=' | '`' =>
                t.error(this)
                t.tagPending.appendAttributeValue(c)
                t.transition(AttributeValue_unquoted)
            case _ =>
                r.unconsume()
                t.transition(AttributeValue_unquoted)
        }
    }
}
class AttributeValue_doubleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeAttributeQuoted(false)
        if (value.size > 0) {
            t.tagPending.appendAttributeValue(value)
        } else {
            t.tagPending.setEmptyAttributeValue()
        }

        let c = r.consume()
        match (c) {
            case '"' => t.transition(AfterAttributeValue_quoted)
            case '&' =>
                let ref = t.consumeCharacterReference('"', true)
                if (ref != None) {
                    t.tagPending.appendAttributeValue(ref())
                } else {
                    t.tagPending.appendAttributeValue('&')
                }
            case v where v == nullChar =>
                t.error(this)
                t.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ => // hit end of buffer in first read, still in attribute
                t.tagPending.appendAttributeValue(c)
        }
    }
}
class AttributeValue_singleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeAttributeQuoted(true)
        if (value.size > 0) {
            t.tagPending.appendAttributeValue(value)
        } else {
            t.tagPending.setEmptyAttributeValue()
        }

        let c = r.consume()
        match (c) {
            case '\'' => t.transition(AfterAttributeValue_quoted)
            case '&' =>
                let ref = t.consumeCharacterReference('\'', true)
                if (ref != None) {
                    t.tagPending.appendAttributeValue(ref())
                } else {
                    t.tagPending.appendAttributeValue('&')
                }
            case v where v == nullChar =>
                t.error(this)
                t.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ => // hit end of buffer in first read, still in attribute
                t.tagPending.appendAttributeValue(c)
        }
    }
}
class AttributeValue_unquoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let value = r.consumeToAnySorted(attributeValueUnquoted)
        if (value.size > 0) {
            t.tagPending.appendAttributeValue(value)
        }

        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeAttributeName)
            case '&' =>
                let ref = t.consumeCharacterReference('>', true)
                if (ref != None) {
                    t.tagPending.appendAttributeValue(ref())
                } else {
                    t.tagPending.appendAttributeValue('&')
                }
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == nullChar =>
                t.error(this)
                t.tagPending.appendAttributeValue(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case '"' | '\'' | '<' | '=' | '`' =>
                t.error(this)
                t.tagPending.appendAttributeValue(c)
            case _ => // hit end of buffer in first read, still in attribute
                t.tagPending.appendAttributeValue(c)
        }
    }
}

// CharacterReferenceInAttributeValue state handled inline
class AfterAttributeValue_quoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeAttributeName)
            case '/' => t.transition(SelfClosingStartTag)
            case '>' =>
                t.emitTagPending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ =>
                r.unconsume()
                t.error(this)
                t.transition(BeforeAttributeName)
        }
    }
}
class SelfClosingStartTag <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                t.tagPending.selfClosing = true
                t.emitTagPending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.transition(Data)
            case _ =>
                r.unconsume()
                t.error(this)
                t.transition(BeforeAttributeName)
        }
    }
}
class BogusComment <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        t.commentPending.append(r.consumeTo('>'))
        let next = r.current()
        if (next == '>' || next == eof) {
            r.consume()
            t.emitCommentPending()
            t.transition(Data)
        }
    }
}
class MarkupDeclarationOpen <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchConsume("--")) {
            t.createCommentPending()
            t.transition(CommentStart)
        } else if (r.matchConsumeIgnoreCase("DOCTYPE")) {
            t.transition(Doctype)
        } else if (r.matchConsume("[CDATA[")) {
            t.createTempBuffer()
            t.transition(CdataSection)
        } else {
            t.error(this)
            t.createBogusCommentPending()
            t.transition(BogusComment)
        }
    }
}
class CommentStart <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => t.transition(CommentStartDash)
            case v where v == nullChar =>
                t.error(this)
                t.commentPending.append(replacementChar)
                t.transition(Comment)
            case '>' =>
                t.error(this)
                t.emitCommentPending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ =>
                r.unconsume()
                t.transition(Comment)
        }
    }
}
class CommentStartDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => t.transition(CommentEnd)
            case v where v == nullChar =>
                t.error(this)
                t.commentPending.append(replacementChar)
                t.transition(Comment)
            case '>' =>
                t.error(this)
                t.emitCommentPending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ =>
                t.commentPending.append(c)
                t.transition(Comment)
        }
    }
}
class CommentState <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.current()
        match (c) {
            case '-' => t.advanceTransition(CommentEndDash)
            case v where v == nullChar =>
                t.error(this)
                r.advance()
                t.commentPending.append(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ => t.commentPending.append(r.consumeToAny(['-', nullChar]))
        }
    }
}
class CommentEndDash <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' => t.transition(CommentEnd)
            case v where v == nullChar =>
                t.error(this)
                t.commentPending.append('-').append(replacementChar)
                t.transition(Comment)
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ =>
                t.commentPending.append('-').append(c)
                t.transition(Comment)
        }
    }
}
class CommentEnd <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                t.emitCommentPending()
                t.transition(Data)
            case v where v == nullChar =>
                t.error(this)
                t.commentPending.append("--").append(replacementChar)
                t.transition(Comment)
            case '!' => t.transition(CommentEndBang)
            case '-' => t.commentPending.append('-')
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ =>
                t.commentPending.append("--").append(c)
                t.transition(Comment)
        }
    }
}
class CommentEndBang <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '-' =>
                t.commentPending.append("--!")
                t.transition(CommentEndDash)
            case '>' =>
                t.emitCommentPending()
                t.transition(Data)
            case v where v == nullChar =>
                t.error(this)
                t.commentPending.append("--!").append(replacementChar)
                t.transition(Comment)
            case v where v == eof =>
                t.eofError(this)
                t.emitCommentPending()
                t.transition(Data)
            case _ =>
                t.commentPending.append("--!").append(c)
                t.transition(Comment)
        }
    }
}
class DoctypeState <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeDoctypeName)
            case v where v == eof =>
                t.eofError(this)

                // note: fall through to > case
                t.error(this)
                t.createDoctypePending()
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case '>' =>
                // catch invalid <!DOCTYPE>
                t.error(this)
                t.createDoctypePending()
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.transition(BeforeDoctypeName)
        }
    }
}
class BeforeDoctypeName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesAsciiAlpha()) {
            t.createDoctypePending()
            t.transition(DoctypeName)
            return
        }
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => () // ignore whitespace
            case v where v == nullChar =>
                t.error(this)
                t.createDoctypePending()
                t.doctypePending.name.append(replacementChar)
                t.transition(DoctypeName)
            case v where v == eof =>
                t.eofError(this)
                t.createDoctypePending()
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.createDoctypePending()
                t.doctypePending.name.append(c)
                t.transition(DoctypeName)
        }
    }
}
class DoctypeName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.matchesLetter()) {
            let name = r.consumeLetterSequence()
            t.doctypePending.name.append(name)
            return
        }
        let c = r.consume()
        match (c) {
            case '>' =>
                t.emitDoctypePending()
                t.transition(Data)
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(AfterDoctypeName)
            case v where v == nullChar =>
                t.error(this)
                t.doctypePending.name.append(replacementChar)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ => t.doctypePending.name.append(c)
        }
    }
}
class AfterDoctypeName <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        if (r.isEmpty()) {
            t.eofError(this)
            t.doctypePending.forceQuirks = true
            t.emitDoctypePending()
            t.transition(Data)
            return
        }
        if (r.matchesAny('\t', '\n', '\r', '\f', ' ')) {
            r.advance() // ignore whitespace
        } else if (r.matches('>')) {
            t.emitDoctypePending()
            t.advanceTransition(Data)
        } else if (r.matchConsumeIgnoreCase(DocumentType.PUBLIC_KEY)) {
            t.doctypePending.pubSysKey = DocumentType.PUBLIC_KEY
            t.transition(AfterDoctypePublicKeyword)
        } else if (r.matchConsumeIgnoreCase(DocumentType.SYSTEM_KEY)) {
            t.doctypePending.pubSysKey = DocumentType.SYSTEM_KEY
            t.transition(AfterDoctypeSystemKeyword)
        } else {
            t.error(this)
            t.doctypePending.forceQuirks = true
            t.advanceTransition(BogusDoctype)
        }
    }
}
class AfterDoctypePublicKeyword <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeDoctypePublicIdentifier)
            case '"' =>
                t.error(this)

                // set public id to empty string
                t.transition(DoctypePublicIdentifier_doubleQuoted)
            case '\'' =>
                t.error(this)

                // set public id to empty string
                t.transition(DoctypePublicIdentifier_singleQuoted)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.transition(BogusDoctype)
        }
    }
}
class BeforeDoctypePublicIdentifier <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '"' => // set public id to empty string
                t.transition(DoctypePublicIdentifier_doubleQuoted)
            case '\'' => // set public id to empty string
                t.transition(DoctypePublicIdentifier_singleQuoted)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.transition(BogusDoctype)
        }
    }
}
class DoctypePublicIdentifier_doubleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '"' => t.transition(AfterDoctypePublicIdentifier)
            case v where v == nullChar =>
                t.error(this)
                t.doctypePending.publicIdentifier.append(replacementChar)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ => t.doctypePending.publicIdentifier.append(c)
        }
    }
}
class DoctypePublicIdentifier_singleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\'' => t.transition(AfterDoctypePublicIdentifier)
            case v where v == nullChar =>
                t.error(this)
                t.doctypePending.publicIdentifier.append(replacementChar)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ => t.doctypePending.publicIdentifier.append(c)
        }
    }
}
class AfterDoctypePublicIdentifier <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BetweenDoctypePublicAndSystemIdentifiers)
            case '>' =>
                t.emitDoctypePending()
                t.transition(Data)
            case '"' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.transition(BogusDoctype)
        }
    }
}
class BetweenDoctypePublicAndSystemIdentifiers <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '>' =>
                t.emitDoctypePending()
                t.transition(Data)
            case '"' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.transition(BogusDoctype)
        }
    }
}
class AfterDoctypeSystemKeyword <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => t.transition(BeforeDoctypeSystemIdentifier)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case '"' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' =>
                t.error(this)

                // system id empty
                t.transition(DoctypeSystemIdentifier_singleQuoted)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
        }
    }
}
class BeforeDoctypeSystemIdentifier <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '"' => // set system id to empty string
                t.transition(DoctypeSystemIdentifier_doubleQuoted)
            case '\'' => // set public id to empty string
                t.transition(DoctypeSystemIdentifier_singleQuoted)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.transition(BogusDoctype)
        }
    }
}
class DoctypeSystemIdentifier_doubleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '"' => t.transition(AfterDoctypeSystemIdentifier)
            case v where v == nullChar =>
                t.error(this)
                t.doctypePending.systemIdentifier.append(replacementChar)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ => t.doctypePending.systemIdentifier.append(c)
        }
    }
}
class DoctypeSystemIdentifier_singleQuoted <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\'' => t.transition(AfterDoctypeSystemIdentifier)
            case v where v == nullChar =>
                t.error(this)
                t.doctypePending.systemIdentifier.append(replacementChar)
            case '>' =>
                t.error(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ => t.doctypePending.systemIdentifier.append(c)
        }
    }
}
class AfterDoctypeSystemIdentifier <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '\t' | '\n' | '\r' | '\f' | ' ' => ()
            case '>' =>
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.eofError(this)
                t.doctypePending.forceQuirks = true
                t.emitDoctypePending()
                t.transition(Data)
            case _ =>
                // NOT force quirks
                t.error(this)
                t.transition(BogusDoctype)
        }
    }
}
class BogusDoctype <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let c = r.consume()
        match (c) {
            case '>' =>
                t.emitDoctypePending()
                t.transition(Data)
            case v where v == eof =>
                t.emitDoctypePending()
                t.transition(Data)
            case _ => () // ignore char
        }
    }
}
class CdataSection <: TokeniserState {
    protected func read(t: Tokeniser, r: CharacterReader): Unit {
        let data = r.consumeTo("]]>")
        t.dataBuffer.append(data)
        if (r.matchConsume("]]>") || r.isEmpty()) {
            t.emit(CDataToken(t.dataBuffer.toString()))
            t.transition(Data)
        } // otherwise, buffer underrun, stay in data section
    }
}
