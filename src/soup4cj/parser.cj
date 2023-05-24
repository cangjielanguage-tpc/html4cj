package soup4cj

/*
 * Parses HTML into a Document. Generally best to use one of the more convenient parse methods in Soup4cj.
 */
public class Parser {
    private var treeBuilder: TreeBuilder
    private var errors: ParseErrorList
    private var _settings: ParseSettings
    private var trackPosition: Bool = false

    /*
     * Create a new Parser, using the specified TreeBuilder
     * @param treeBuilder to:TreeBuilder use to parse input into Documents.
     */
    init(treeBuilder: TreeBuilder) {throw Exception()}

    private init(copy: Parser) {throw Exception()}

    /*
       Creates a new Parser as a deep copy of this; including initializing a new TreeBuilder. Allows independent (multi-threaded) use.
       @return a copied parser
     */
    public func newInstance(): Parser {throw Exception()}

    public func parseInput(html: String, baseUri: String): Document {throw Exception()}

    func parseInput(inputHtml: StringReader, baseUri: String): Document {throw Exception()}

    public func parseFragmentInput(fragment: String, context: ?Element, baseUri: String): ArrayList<Node> {throw Exception()}

    // gets & sets
    /*
     * Get the currently:TreeBuilder in use.
     * @return current TreeBuilder.
     */
    func getTreeBuilder(): TreeBuilder {throw Exception()}

    /*
     * Update the used:TreeBuilder when parsing content.
     * @param treeBuilder new TreeBuilder
     * @return this, for chaining
     */
    func setTreeBuilder(treeBuilder: TreeBuilder): Parser {throw Exception()}

    /*
     * Check if parse error tracking is enabled.
     * @return current track error state.
     */
    public func isTrackErrors(): Bool {throw Exception()}

    /*
     * Enable or disable parse error tracking for the next parse.
     * @param maxErrors the maximum number of errors to track. Set to 0 to disable.
     * @return this, for chaining
     */
    public func setTrackErrors(maxErrors: Int64): Parser {throw Exception()}

    /*
     * Retrieve the parse errors, if any, from the last parse.
     * @return list of parse errors, up to the size of the maximum errors tracked.
     * @see #setTrackErrors(int)
     */
    public func getErrors(): ParseErrorList {throw Exception()}

    /*
       Test if position tracking is enabled. If it is, Nodes will have a Position to track where in the original input
       source they were created from. By default, tracking is not enabled.
     * @return current track position setting
     */
    public func isTrackPosition(): Bool {throw Exception()}

    /*
       Enable or disable source position tracking. If enabled, Nodes will have a Position to track where in the original
       input source they were created from.
       @param trackPosition position tracking setting; true to enable
       @return this Parser, for chaining
     */
    public func setTrackPosition(trackPosition: Bool): Parser {throw Exception()}

    /*
       Update the ParseSettings of this Parser, to control the case sensitivity of tags and attributes.
     * @param settings the new settings
     * @return this Parser
     */
    public func settings(settings: ParseSettings): Parser {throw Exception()}

    /*
       Gets the current ParseSettings for this Parser
     * @return current ParseSettings
     */
    public func settings(): ParseSettings {throw Exception()}

    /*
       (An internal method, visible for Element. For HTML parse, signals that script and style text should be treated as
       Data Nodes).
     */
    func isContentForTagData(normalName: String): Bool {throw Exception()}

    // static parse functions below
    /*
     * Parse HTML into a Document.
     *
     * @param html HTML to parse
     * @param baseUri base URI of document (i.e. original fetch location), for resolving relative URLs.
     *
     * @return parsed Document
     */
    public static func parse(html: String, baseUri: String): Document {throw Exception()}

    /*
     * Parse a fragment of HTML into a list of nodes. The context element, if supplied, supplies parsing context.
     *
     * @param fragmentHtml the fragment of HTML to parse
     * @param context (optional) the element that this HTML fragment is being parsed for (i.e. for inner HTML). This
     * provides stack context (for implicit element creation).
     * @param baseUri base URI of document (i.e. original fetch location), for resolving relative URLs.
     *
     * @return list of nodes parsed from the input HTML. Note that the context element, if supplied, is not modified.
     */
    public static func parseFragment(fragmentHtml: String, context: ?Element, baseUri: String): ArrayList<Node> {throw Exception()}

    /*
     * Parse a fragment of HTML into a list of nodes. The context element, if supplied, supplies parsing context.
     *
     * @param fragmentHtml the fragment of HTML to parse
     * @param context (optional) the element that this HTML fragment is being parsed for (i.e. for inner HTML). This
     * provides stack context (for implicit element creation).
     * @param baseUri base URI of document (i.e. original fetch location), for resolving relative URLs.
     * @param errorList list to add errors to
     *
     * @return list of nodes parsed from the input HTML. Note that the context element, if supplied, is not modified.
     */
    public static func parseFragment(fragmentHtml: String, context: ?Element, baseUri: String, errorList: ParseErrorList): ArrayList<Node> {throw Exception()}

    /*
     * Parse a fragment of XML into a list of nodes.
     *
     * @param fragmentXml the fragment of XML to parse
     * @param baseUri base URI of document (i.e. original fetch location), for resolving relative URLs.
     * @return list of nodes parsed from the input XML.
     */
    public static func parseXmlFragment(fragmentXml: String, baseUri: String): ArrayList<Node> {throw Exception()}

    /*
     * Parse a fragment of HTML into the body of a Document.
     *
     * @param bodyHtml fragment of HTML
     * @param baseUri base URI of document (i.e. original fetch location), for resolving relative URLs.
     *
     * @return Document, with empty head, and HTML parsed into body
     */
    public static func parseBodyFragment(bodyHtml: String, baseUri: String): Document {throw Exception()}

    /*
     * Utility method to unescape HTML entities from a string
     * @param string HTML escaped string
     * @param inAttribute if the string is to be escaped in strict mode (as attributes are)
     * @return an unescaped string
     */
    public static func unescapeEntities(string: String, inAttribute: Bool): String {throw Exception()}

    // builders
    
    /*
     * Create a new HTML parser. This parser treats input as HTML5, and enforces the creation of a normalised document,
     * based on a knowledge of the semantics of the incoming tags.
     * @return a new HTML parser.
     */
    public static func htmlParser(): Parser {throw Exception()}

    /*
     * Create a new XML parser. This parser assumes no knowledge of the incoming tags and does not treat it as HTML,
     * rather creates a simple tree directly from the input.
     * @return a new simple XML parser.
     */
    public static func xmlParser(): Parser {throw Exception()}
}
