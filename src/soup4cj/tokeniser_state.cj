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
    protected static func handleDataEndTag(t: Tokeniser, r: CharacterReader, elseTransition: TokeniserState): Unit {}

    protected static func readRawData(
        t: Tokeniser,
        r: CharacterReader,
        current: TokeniserState,
        advance: TokeniserState
    ): Unit {}

    protected static func readCharRef(t: Tokeniser, advance: TokeniserState): Unit {}

    protected static func readEndTag(t: Tokeniser, r: CharacterReader, a: TokeniserState, b: TokeniserState): Unit {}

    protected static func handleDataDoubleEscapeTag(
        t: Tokeniser,
        r: CharacterReader,
        primary: TokeniserState,
        fallback: TokeniserState
    ): Unit {}
}

class Data <: TokeniserState {
    // in data state, gather characters until a character reference or tag is found
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CharacterReferenceInData <: TokeniserState {
    // from & in data
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class Rcdata <: TokeniserState {
    // handles data in title, textarea etc
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CharacterReferenceInRcdata <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class Rawtext <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptData <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class PLAINTEXT <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class TagOpen <: TokeniserState {
    // from < in data
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class EndTagOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class TagName <: TokeniserState {
    // from < or </ in data, will have start or end tag pending
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class RcdataLessthanSign <: TokeniserState {
    // from < in rcdata
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class RCDATAEndTagOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class RCDATAEndTagName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
    private func anythingElse(t: Tokeniser, r: CharacterReader) {}
}
class RawtextLessthanSign <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class RawtextEndTagOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class RawtextEndTagName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataLessthanSign <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEndTagOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEndTagName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapeStart <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapeStartDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscaped <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapedDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapedDashDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapedLessthanSign <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapedEndTagOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataEscapedEndTagName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscapeStart <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscaped <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscapedDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscapedDashDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscapedLessthanSign <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class ScriptDataDoubleEscapeEnd <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BeforeAttributeName <: TokeniserState {
    // from tagname <xxx
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AttributeName <: TokeniserState {
    // from before attribute name
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterAttributeName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BeforeAttributeValue <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AttributeValue_doubleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AttributeValue_singleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AttributeValue_unquoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}

// CharacterReferenceInAttributeValue state handled inline
class AfterAttributeValue_quoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class SelfClosingStartTag <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BogusComment <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class MarkupDeclarationOpen <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentStart <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentStartDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentState <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentEndDash <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentEnd <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CommentEndBang <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypeState <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BeforeDoctypeName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypeName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterDoctypeName <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterDoctypePublicKeyword <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BeforeDoctypePublicIdentifier <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypePublicIdentifier_doubleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypePublicIdentifier_singleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterDoctypePublicIdentifier <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BetweenDoctypePublicAndSystemIdentifiers <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterDoctypeSystemKeyword <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BeforeDoctypeSystemIdentifier <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypeSystemIdentifier_doubleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class DoctypeSystemIdentifier_singleQuoted <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class AfterDoctypeSystemIdentifier <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class BogusDoctype <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
class CdataSection <: TokeniserState {
    protected override func read(t: Tokeniser, r: CharacterReader): Unit {}
}
