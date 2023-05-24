package soup4cj

/*
 * TreeBuilder
 */
abstract class TreeBuilder {
    protected var parser: ?Parser = None
    var reader: ?CharacterReader = None
    var tokeniser: ?Tokeniser = None
    protected var doc: ?Document = None // current doc we are building into
    protected var stack: ?ArrayList<Element> = None // the stack of open elements
    protected var baseUri: ?String = None // current base uri, for creatingelements
    protected var currentToken: ?Token = None // currentToken is used only for error tracking.
    protected var settings: ?ParseSettings = None
    var seenTags: ?HashMap<String, Tag> = None // tags we've used in this parse; saves tag GC for custom tags.

    private let start: StartTagToken = StartTagToken() // start tag to process
    private let end: EndTagToken = EndTagToken()

    protected func defaultSettings(): ParseSettings

    private var trackSourceRange: Bool = false // optionally tracks the source range of nodes

    protected open func initialiseParse(input: StringReader, baseUri: String, parser: Parser): Unit {throw Exception()}

    func parse(input: StringReader, baseUri: String, parser: Parser): Document {throw Exception()}

    /*
       Create acopy of this TreeBuilder
       @return copy, ready for aparse
     */
    protected func newInstance(): TreeBuilder

    protected func parseFragment(inputFragment: String, context: ?Element, baseUri: String, parser: Parser): ArrayList<Node>

    protected func runParser(): Unit {throw Exception()}

    protected func process(token: Token): Bool

    protected func processStartTag(name: String): Bool {throw Exception()}

    func processStartTag(name: String, attrs: Attributes): Bool {throw Exception()}

    protected func processEndTag(name: String): Bool {throw Exception()}

    /*
       Get the current element (last on the stack). If all items have been removed, returns the document instead
       (which might not actually be on the stack; use stack.size() == 0 to test if required.
       @return the last element on the stack, if any; or the root document
     */
    protected func currentElement(): Element {throw Exception()}

    /*
       Checks if the Current Element's normal name equals the supplied name.
       @param normalName name to check
       @return true if there is a current element on the stack, and its name equals the supplied
     */
    protected func currentElementIs(normalName: String): Bool {throw Exception()}

    /*
     * If the parser is tracking errors, add an error at the current position.
     * @param msg error message template
     * @param args template arguments
     */
    protected func error(msg: String): Unit {throw Exception()}

    /*
       (An internal method, visible for Element. For HTML parse, signals that script and style text should be treated as
       Data Nodes).
     */
    protected open func isContentForTagData(normalName: String): Bool {throw Exception()}

    func tagFor(tagName: String, settings: ParseSettings): Tag {throw Exception()}

    /*
       Called by implementing TreeBuilders when a node has been inserted. This implementation includes optionally tracking
       the source range of the node.
     * @param node the node that was just inserted
     * @param token the (optional) token that created this node
     */
    protected func onNodeInserted(node: Node, token: ?Token) {throw Exception()}

    /*
       Called by implementing TreeBuilders when a node is explicitly closed. This implementation includes optionally
       tracking the closing source range of the node.
     * @param node the node being closed
     * @param token the end-tag token that closed this node
     */
    protected func onNodeClosed(node: Node, token: Token) {throw Exception()}

    private func trackNodePosition(node: Node, token: ?Token, start: Bool) {throw Exception()}
}
