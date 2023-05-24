package soup4cj

/*
 * HTML Tree Builder; creates a DOM from Tokens.
 */
class HtmlTreeBuilder <: TreeBuilder {
    static let InTableFoster = Constants.InTableFoster

    // tag searches. must be sorted, used in inSorted. HtmlTreeBuilderTest validates they're sorted.
    static let TagsSearchInScope: Array<String> = ["applet", "caption", "html", "marquee", "object", "table", "td", "th"]
    static let TagSearchList: Array<String> = ["ol", "ul"]
    static let TagSearchButton: Array<String> = ["button"]
    static let TagSearchTableScope: Array<String> = ["html", "table"]
    static let TagSearchSelectScope: Array<String> = ["optgroup", "option"]
    static let TagSearchEndTags: Array<String> = ["dd", "dt", "li", "optgroup", "option", "p", "rb", "rp", "rt", "rtc"]
    static let TagThoroughSearchEndTags: Array<String> = [
        "caption",
        "colgroup",
        "dd",
        "dt",
        "li",
        "optgroup",
        "option",
        "p",
        "rb",
        "rp",
        "rt",
        "rtc",
        "tbody",
        "td",
        "tfoot",
        "th",
        "thead",
        "tr"
    ]
    static let TagSearchSpecial: Array<String> = [
        "address",
        "applet",
        "area",
        "article",
        "aside",
        "base",
        "basefont",
        "bgsound",
        "blockquote",
        "body",
        "br",
        "button",
        "caption",
        "center",
        "col",
        "colgroup",
        "command",
        "dd",
        "details",
        "dir",
        "div",
        "dl",
        "dt",
        "embed",
        "fieldset",
        "figcaption",
        "figure",
        "footer",
        "form",
        "frame",
        "frameset",
        "h1",
        "h2",
        "h3",
        "h4",
        "h5",
        "h6",
        "head",
        "header",
        "hgroup",
        "hr",
        "html",
        "iframe",
        "img",
        "input",
        "isindex",
        "li",
        "link",
        "listing",
        "marquee",
        "menu",
        "meta",
        "nav",
        "noembed",
        "noframes",
        "noscript",
        "object",
        "ol",
        "p",
        "param",
        "plaintext",
        "pre",
        "script",
        "section",
        "select",
        "style",
        "summary",
        "table",
        "tbody",
        "td",
        "textarea",
        "tfoot",
        "th",
        "thead",
        "title",
        "tr",
        "ul",
        "wbr",
        "xmp"
    ]

    public static let MaxScopeSearchDepth = 100 // prevents the parser bogging down in exceptionally broken pages

    private var _state: ?HtmlTreeBuilderState = None // the current state
    private var _originalState: ?HtmlTreeBuilderState = None // original / marked state

    private var baseUriSetFromDoc = false
    private var headElement: ?Element = None // the current head element
    private var formElement: ?FormElement = None // the current form element
    private var contextElement: ?Element = None // fragment parse context -- could be None even if fragment parsing
    private var formattingElements: ArrayList<?Element> = ArrayList<?Element>() // active (open) formatting elements
    private var tmplInsertMode: ArrayList<HtmlTreeBuilderState> = ArrayList<HtmlTreeBuilderState>() // stack of Template Insertion modes
    private var pendingTableCharacters: ArrayList<String> = ArrayList<String>() // chars in table to be shifted out
    private var emptyEnd: ?EndTagToken = None // reused empty end tag

    private var _framesetOk = false // if ok to go into frameset
    private var fosterInserts = false // if next inserts should be fostered
    private var fragmentParsing = false // if parsing a fragment of html

    protected override func defaultSettings(): ParseSettings {throw Exception()}

    protected override func newInstance(): HtmlTreeBuilder {throw Exception()}

    protected func initialiseParse(input: StringReader, baseUri: String, parser: Parser): Unit {throw Exception()}

    protected override func parseFragment(inputFragment: String, context: ?Element, baseUri: String, parser: Parser): ArrayList<Node> {throw Exception()}

    protected func process(token: Token): Bool {throw Exception()}

    func process(token: Token, state: HtmlTreeBuilderState): Bool {throw Exception()}

    func transition(state: HtmlTreeBuilderState): Unit {throw Exception()}

    func state(): HtmlTreeBuilderState {throw Exception()}

    func markInsertionMode(): Unit {throw Exception()}

    func originalState(): HtmlTreeBuilderState {throw Exception()}

    func framesetOk(framesetOk: Bool): Unit {throw Exception()}

    func framesetOk(): Bool {throw Exception()}

    func getDocument(): Document {throw Exception()}

    func getBaseUri(): String {throw Exception()}

    func maybeSetBaseUri(base: Element): Unit {throw Exception()}

    func isFragmentParsing(): Bool {throw Exception()}

    func error(state: HtmlTreeBuilderState): Unit {throw Exception()}

    func insert(startTag: StartTagToken): Element {throw Exception()}

    func insertStartTag(startTagName: String): Element {throw Exception()}

    func insert(el: Element): Unit {throw Exception()}

    private func insert(el: Element, token: ?Token): Unit {throw Exception()}

    func insertEmpty(startTag: StartTagToken): Element {throw Exception()}

    func insertForm(startTag: StartTagToken, onStackBool: Bool, checkTemplateStack: Bool): FormElement {throw Exception()}

    func insert(commentToken: CommentToken): Unit {throw Exception()}

    func insert(characterToken: CharacterToken): Unit {throw Exception()}

    private func insertNode(node: Node, token: ?Token): Unit {throw Exception()}

    func pop(): Element {throw Exception()}

    func push(element: Element): Unit {throw Exception()}

    func getStack(): ArrayList<Element> {throw Exception()}

    func onStack(el: Element): Bool {throw Exception()}

    func onStack(elName: String): Bool {throw Exception()}

    private static let maxQueueDepth: Int64 = 256 // an arbitrary tension poInt64 between real HTML and crafted pain
    private func onStack(queue: ArrayList<Element>, element: Element): Bool {throw Exception()}
    private func onStack(queue: ArrayList<?Element>, element: ?Element): Bool {throw Exception()}

    func getFromStack(elName: String): ?Element {throw Exception()}

    func removeFromStack(el: Element): Bool {throw Exception()}

    func popStackToClose(elName: String): ?Element {throw Exception()}

    // elnames is sorted, comes from Constants
    func popStackToClose(elNames: Array<String>): Unit {throw Exception()}

    func popStackToBefore(elName: String): Unit {throw Exception()}

    func clearStackToTableContext(): Unit {throw Exception()}

    func clearStackToTableBodyContext(): Unit {throw Exception()}

    func clearStackToTableRowContext(): Unit {throw Exception()}

    private func clearStackToContext(nodeNames: Array<String>): Unit {throw Exception()}

    func aboveOnStack(el: Element): ?Element {throw Exception()}

    func insertOnStackAfter(after: Element, inEle: Element): Unit {throw Exception()}

    func replaceOnStack(out: Element, inEle: Element): Unit {throw Exception()}

    private func replaceInQueue(queue: ArrayList<Element>, out: Element, inEle: Element): Unit {throw Exception()}
    private func replaceInQueue(queue: ArrayList<?Element>, out: Element, inEle: Element): Unit {throw Exception()}

    /*
     * Reset the insertion mode, by searching up the stack for an appropriate insertion mode. The stack search depth
     * is limited to #maxQueueDepth.
     * @return true if the insertion mode was actually changed.
     */
    func resetInsertionMode(): Bool {throw Exception()}

    /* Places the body back onto the stack and moves to InBody, for cases in AfterBody / AfterAfterBody when more content comes */
    func resetBody(): Unit {throw Exception()}

    private let specificScopeTarget: Array<String> = [""]

    private func inSpecificScope(targetName: String, baseTypes: Array<String>, extraTypes: ?Array<String>): Bool {throw Exception()}

    private func inSpecificScope(targetNames: Array<String>, baseTypes: Array<String>, extraTypes: ?Array<String>): Bool {throw Exception()}

    func inScope(targetNames: Array<String>): Bool {throw Exception()}

    func inScope(targetName: String): Bool {throw Exception()}

    func inScope(targetName: String, extras: ?Array<String>): Bool {throw Exception()}

    func inListItemScope(targetName: String): Bool {throw Exception()}

    func inButtonScope(targetName: String): Bool {throw Exception()}

    func inTableScope(targetName: String): Bool {throw Exception()}

    func inSelectScope(targetName: String): Bool {throw Exception()}

    func setHeadElement(headElement: Element): Unit {throw Exception()}

    func getHeadElement(): Element {throw Exception()}

    func isFosterInserts(): Bool {throw Exception()}

    func setFosterInserts(fosterInserts: Bool): Unit {throw Exception()}

    func getFormElement(): ?FormElement {throw Exception()}

    func setFormElement(formElement: ?FormElement): Unit {throw Exception()}

    func newPendingTableCharacters(): Unit {throw Exception()}

    func getPendingTableCharacters(): ArrayList<String> {throw Exception()}

    /*
       13.2.6.3 Closing elements that have implied end tags
       When the steps below require the UA to generate implied end tags, then, while the current node is a dd element, a dt element, an li element, an optgroup element, an option element, a p element, an rb element, an rp element, an rt element, or an rtc element, the UA must pop the current node off the stack of open elements.
    
       If a step requires the UA to generate implied end tags but lists an element to exclude from the process, then the UA must perform the above steps as if that element was not in the above list.
    
       When the steps below require the UA to generate all implied end tags thoroughly, then, while the current node is a caption element, a colgroup element, a dd element, a dt element, an li element, an optgroup element, an option element, a p element, an rb element, an rp element, an rt element, an rtc element, a tbody element, a td element, a tfoot element, a th element, a thead element, or a tr element, the UA must pop the current node off the stack of open elements.
    
       @param excludeIf:Tag a step requires the UA to generate implied end tags but lists an element to exclude from the
       process, then the UA must perform the above steps as if that element was not in the above list.
     */
    func generateImpliedEndTags(excludeTag: String): Unit {throw Exception()}

    func generateImpliedEndTags(): Unit {throw Exception()}

    /*
       Pops elements off the stack according to the implied end tag rules
       @param thorough if we are thorough (includes table elements etc) or not
     */
    func generateImpliedEndTags(thorough: Bool): Unit {throw Exception()}

    func closeElement(name: String): Unit {throw Exception()}

    func isSpecial(el: Element): Bool {throw Exception()}

    func lastFormattingElement(): ?Element {throw Exception()}

    func positionOfElement(el: Element): Int64 {throw Exception()}

    func removeLastFormattingElement(): ?Element {throw Exception()}

    // active formatting elements
    func pushActiveFormattingElements(inEle: Element): Unit {throw Exception()}

    func pushWithBookmark(inEle: Element, bookmark: Int64): Unit {throw Exception()}

    func checkActiveFormattingElements(inEle: Element): Unit {throw Exception()}

    private func isSameFormattingElement(a: Element, b: Element): Bool {throw Exception()}

    func reconstructFormattingElements(): Unit {throw Exception()}
    private static let maxUsedFormattingElements: Int64 = 12 // limit how many elements get recreated

    func clearFormattingElementsToLastMarker(): Unit {throw Exception()}

    func removeFromActiveFormattingElements(el: Element): Unit {throw Exception()}

    func isInActiveFormattingElements(el: Element): Bool {throw Exception()}

    func getActiveFormattingElement(nodeName: String): ?Element {throw Exception()}

    func replaceActiveFormattingElement(out: Element, inEle: Element): Unit {throw Exception()}

    func insertMarkerToFormattingElements(): Unit {throw Exception()}

    func insertInFosterParent(inNode: Node): Unit {throw Exception()}

    // Template Insertion Mode stack
    func pushTemplateMode(state: HtmlTreeBuilderState): Unit {throw Exception()}

    func popTemplateMode(): ?HtmlTreeBuilderState {throw Exception()}

    func templateModeSize(): Int64 {throw Exception()}

    func currentTemplateMode(): ?HtmlTreeBuilderState {throw Exception()}

    func toString(): String {throw Exception()}

    protected func isContentForTagData(normalName: String): Bool {throw Exception()}
}
