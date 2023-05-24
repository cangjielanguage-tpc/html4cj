package soup4cj

/*
 * The Tree Builder's current state. Each state embodies the processing for the state, and transitions to other states.
 */
abstract class HtmlTreeBuilderState <: ToString {
    protected static let nullString: String = "\u{0}"

    static let Initial = Initial()
    static let BeforeHtml = BeforeHtml()
    static let BeforeHead = BeforeHead()
    static let InHead = InHead()
    static let InHeadNoscript = InHeadNoscript()
    static let AfterHead = AfterHead()
    static let InBody = InBody()
    static let Text = Text()
    static let InTable = InTable()
    static let InTableText = InTableText()
    static let InCaption = InCaption()
    static let InColumnGroup = InColumnGroup()
    static let InTableBody = InTableBody()
    static let InRow = InRow()
    static let InCell = InCell()
    static let InSelect = InSelect()
    static let InSelectInTable = InSelectInTable()
    static let InTemplate = InTemplate()
    static let AfterBody = AfterBody()
    static let InFrameset = InFrameset()
    static let AfterFrameset = AfterFrameset()
    static let AfterAfterBody = AfterAfterBody()
    static let AfterAfterFrameset = AfterAfterFrameset()
    static let ForeignContent = ForeignContent()

    protected func process(t: Token, tb: HtmlTreeBuilder): Bool

    protected static func isWhitespace(t: Token): Bool {throw Exception()}

    protected static func isWhitespace(data: String): Bool {throw Exception()}

    protected static func handleRcData(startTag: StartTagToken, tb: HtmlTreeBuilder): Unit {throw Exception()}

    protected static func handleRawtext(startTag: StartTagToken, tb: HtmlTreeBuilder): Unit {throw Exception()}
}

// lists of tags to search through
class Constants {
    static let InHeadEmpty: Array<String> = ["base", "basefont", "bgsound", "command", "link"]
    static let InHeadRaw: Array<String> = ["noframes", "style"]
    static let InHeadEnd: Array<String> = ["body", "br", "html"]
    static let AfterHeadBody: Array<String> = ["body", "br", "html"]
    static let BeforeHtmlToHead: Array<String> = ["body", "br", "head", "html"]
    static let InHeadNoScriptHead: Array<String> = ["basefont", "bgsound", "link", "meta", "noframes", "style"]
    static let InBodyStartToHead: Array<String> = [
        "base",
        "basefont",
        "bgsound",
        "command",
        "link",
        "meta",
        "noframes",
        "script",
        "style",
        "template",
        "title"
    ]
    static let InBodyStartPClosers: Array<String> = [
        "address",
        "article",
        "aside",
        "blockquote",
        "center",
        "details",
        "dir",
        "div",
        "dl",
        "fieldset",
        "figcaption",
        "figure",
        "footer",
        "header",
        "hgroup",
        "menu",
        "nav",
        "ol",
        "p",
        "section",
        "summary",
        "ul"
    ]
    static let Headings: Array<String> = ["h1", "h2", "h3", "h4", "h5", "h6"]
    static let InBodyStartLiBreakers: Array<String> = ["address", "div", "p"]
    static let DdDt: Array<String> = ["dd", "dt"]
    static let InBodyStartApplets: Array<String> = ["applet", "marquee", "object"]
    static let InBodyStartMedia: Array<String> = ["param", "source", "track"]
    static let InBodyStartInputAttribs: Array<String> = ["action", "name", "prompt"]
    static let InBodyStartDrop: Array<String> = [
        "caption",
        "col",
        "colgroup",
        "frame",
        "head",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InBodyEndClosers: Array<String> = [
        "address",
        "article",
        "aside",
        "blockquote",
        "button",
        "center",
        "details",
        "dir",
        "div",
        "dl",
        "fieldset",
        "figcaption",
        "figure",
        "footer",
        "header",
        "hgroup",
        "listing",
        "menu",
        "nav",
        "ol",
        "pre",
        "section",
        "summary",
        "ul"
    ]
    static let InBodyEndAdoptionFormatters: Array<String> = [
        "a",
        "b",
        "big",
        "code",
        "em",
        "font",
        "i",
        "nobr",
        "s",
        "small",
        "strike",
        "strong",
        "tt",
        "u"
    ]
    static let InBodyEndTableFosters: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InTableToBody: Array<String> = ["tbody", "tfoot", "thead"]
    static let InTableAddBody: Array<String> = ["td", "th", "tr"]
    static let InTableToHead: Array<String> = ["script", "style", "template"]
    static let InCellNames: Array<String> = ["td", "th"]
    static let InCellBody: Array<String> = ["body", "caption", "col", "colgroup", "html"]
    static let InCellTable: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InCellCol: Array<String> = ["caption", "col", "colgroup", "tbody", "td", "tfoot", "th", "thead", "tr"]
    static let InTableEndErr: Array<String> = [
        "body",
        "caption",
        "col",
        "colgroup",
        "html",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InTableFoster: Array<String> = ["table", "tbody", "tfoot", "thead", "tr"]
    static let InTableBodyExit: Array<String> = ["caption", "col", "colgroup", "tbody", "tfoot", "thead"]
    static let InTableBodyEndIgnore: Array<String> = ["body", "caption", "col", "colgroup", "html", "td", "th", "tr"]
    static let InRowMissing: Array<String> = ["caption", "col", "colgroup", "tbody", "tfoot", "thead", "tr"]
    static let InRowIgnore: Array<String> = ["body", "caption", "col", "colgroup", "html", "td", "th"]
    static let InSelectEnd: Array<String> = ["input", "keygen", "textarea"]
    static let InSelectTableEnd: Array<String> = ["caption", "table", "tbody", "td", "tfoot", "th", "thead", "tr"]
    static let InTableEndIgnore: Array<String> = ["tbody", "tfoot", "thead"]
    static let InHeadNoscriptIgnore: Array<String> = ["head", "noscript"]
    static let InCaptionIgnore: Array<String> = [
        "body",
        "col",
        "colgroup",
        "html",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let InTemplateToHead: Array<String> = [
        "base",
        "basefont",
        "bgsound",
        "link",
        "meta",
        "noframes",
        "script",
        "style",
        "template",
        "title"
    ]
    static let InTemplateToTable: Array<String> = ["caption", "colgroup", "tbody", "tfoot", "thead"]
}
let inSorted = StringUtil.inSorted
class Initial <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class BeforeHtml <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class BeforeHead <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InHead <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: TreeBuilder): Bool {throw Exception()}
}
class InHeadNoscript <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class AfterHead <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InBody <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func inBodyStartTag(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
    private static let MaxStackScan: Int64 = 24 // used for DD / DT scan, prevents runaway

    private func inBodyEndTag(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    func anyOtherEndTag(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    // Adoption Agency Algorithm.
    private func inBodyEndTagAdoption(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class Text <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}

    // in script, style etc. normally treated as data tags
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InTable <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InTableText <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InCaption <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InColumnGroup <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InTableBody <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func exitTableBody(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InRow <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func handleMissingTr(t: Token, tb: TreeBuilder): Bool {throw Exception()}
}
class InCell <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func closeCell(tb: HtmlTreeBuilder): Unit {throw Exception()}
}
class InSelect <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}

    private func anythingElse(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InSelectInTable <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InTemplate <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class AfterBody <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class InFrameset <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class AfterFrameset <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class AfterAfterBody <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class AfterAfterFrameset <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
class ForeignContent <: HtmlTreeBuilderState {
    public func toString() {throw Exception()}
    protected func process(t: Token, tb: HtmlTreeBuilder): Bool {throw Exception()}
}
