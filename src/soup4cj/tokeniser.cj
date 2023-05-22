package soup4cj

class Tokeniser {
    static let replacementChar: Char = '\u{FFFD}' // replaces null Character
    private static let notCharRefCharsSorted: Array<Char> = ['\t', '\n', '\f', '\r', ' ', '&', '<']

    // Some illegal Character escapes are parsed by browsers as windows-1252 instead.
    static let win1252ExtensionsStart = 0x80
    static let win1252Extensions: Array<Int64> = [
        // we could build this manually, but Windows-1252 is not a standard Charset 
        // so that could break on some platforms 
        // this table is verified with a test
        0x20AC,
        0x0081,
        0x201A,
        0x0192,
        0x201E,
        0x2026,
        0x2020,
        0x2021,
        0x02C6,
        0x2030,
        0x0160,
        0x2039,
        0x0152,
        0x008D,
        0x017D,
        0x008F,
        0x0090,
        0x2018,
        0x2019,
        0x201C,
        0x201D,
        0x2022,
        0x2013,
        0x2014,
        0x02DC,
        0x2122,
        0x0161,
        0x203A,
        0x0153,
        0x009D,
        0x017E,
        0x0178
    ]

    private let reader: CharacterReader // html input
    private let errors: ParseErrorList // errors found while tokenising

    private var state: TokeniserState = TokeniserState.Data // current tokenisation state
    private var emitPending: ?Token = None // the token we are about to emit on next read
    private var isEmitPending: Bool = false
    private var CharsString: ?String = None // Characters pending an emit. Will fall to CharsBuilder if more than one
    private let CharsBuilder: StringBuilder = StringBuilder() // buffers Characters to output as one token, if more than one emit per read
    let dataBuffer: StringBuilder = StringBuilder() // buffers data looking for </script>

    let startPending: StartTagToken = StartTagToken()
    let endPending: EndTagToken = EndTagToken()
    var tagPending: TagToken = startPending // tag we are building up: start or end pending
    let CharPending: CharacterToken = CharacterToken()
    let doctypePending: DoctypeToken = DoctypeToken() // doctype building up
    let commentPending: CommentToken = CommentToken() // comment building up
    private var lastStartTag: ?String = None // the last start tag emitted, to test appropriate end tag
    private var lastStartCloseSeq: ?String = None // "</" + lastStartTag, so we can quickly check for that in RCData

    private static let Unset: Int64 = -1
    private var markupStartPos: Int64 = Unset // reader pos at the start of markup / Characters. updated on state transition
    private var CharStartPos: Int64 = Unset

    init(reader: CharacterReader, errors: ParseErrorList) {
        this.reader = reader
        this.errors = errors
    }

    
}
