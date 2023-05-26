package soup4cj

/*
 * A HTML Document.
 */
public open class Document <: Element & Equatable<Document> {
    private static let titleEval: Evaluator = EvaluatorTag("title")

    private var documentOutputSettings: DocumentOutputSettings = DocumentOutputSettings()

    private var quirksModeValue: QuirksMode = QuirksMode.noQuirks

    private var locationVlaue: String

    private var updateMetaCharset: Bool = false

    /*
       Create a new, empty Document.
     *
     * @param baseUri base URI of document
     */
    public init(baseUri: String) {
        super(Tag.valueOf("#root", ParseSettings.htmlDefault), baseUri)
        this.locationVlaue = baseUri
    }

    /*
     * Get the URL this Document was parsed from. If the starting URL is a redirect,
     * this will return the final URL from which the document was served from.
     *
     * @return location
     */
    public func location(): String {
        return locationVlaue
    }

    /*
     * Returns this Document's doctype.
     *
     * @return document type, or null if not set
     */
    public func documentType(): ?DocumentType {
        for (node in childNodesValue) {
            if (node is DocumentType) {
                return (node as DocumentType)()
            } else if (!(node is LeafNode)) {
                break
            }
        }
        return None
    }

    /*
     * Create a new Element, with this document's base uri. Does not make the new element a child of this document.
     *
     * @param tagName element tag name
     * @return new element
     */
    public func createElement(tagName: String): Element {
        return Element(Tag.valueOf(tagName, ParseSettings.preserveCase), this.baseUri())
    }

    /*
     * merge multiple or contents into one, delete the remainder, and ensure they are owned by
     */
    private func normaliseStructure(tag: String, htmlEl: Element): Unit {
        var elements: Elements = this.getElementsByTag(tag)

        // will always be available as created above if not existent
        var master: ?Element = elements.first()
        if (elements.elementArr.size > 1) {
            // dupes, move contents to master
            var toMove: ArrayList<Node> = ArrayList<Node>()
            for (i in 1..elements.elementArr.size) {
                var dupe: Node = elements.elementArr[i]
                toMove.appendAll(dupe.ensureChildNodes())
                dupe.remove()
            }
            for (dupe in toMove) {
                master().appendChild(dupe)
            }
        }

        // ensure parented by <html>
        if (master().parentElement() != None && master().parentElement()() != htmlEl) {
            // includes remove()          
            htmlEl.appendChild(master())
        }
    }

    public override func outerHtml(): String {
        // no outer wrapper tag
        return super.html()
    }

    public override func nodeName(): String {
        return "#document"
    }

    /*
     * Returns the charset used in this document.
     *
     * @return Current Charset
     */
    public func charset(): String {
        return documentOutputSettings.charset()
    }

    /*
     * Sets whether the element with charset information in this document is updated on changes through or not.
     *
     * @param update If true the element updated on charset changes,false if not
     */
    public func updateMetaCharsetElement(update: Bool): Unit {
        this.updateMetaCharset = update
    }

    /*
     * Returns whether the element with charset information in this document is updated on changes through or not.
     *
     * @return Returns true if the element is updated on charset changes, false if not
     */
    public func updateMetaCharsetElement(): Bool {
        return updateMetaCharset
    }

    public override func clone(): Document {
        var clone: Document = Document(baseUri())
        clone.documentOutputSettings = this.documentOutputSettings.clone()
        clone.quirksModeValue = this.quirksModeValue
        clone.updateMetaCharset = this.updateMetaCharset
        clone.locationVlaue = this.locationVlaue
        clone.tagValue = this.tagValue
        var listNode: ArrayList<Node> = ArrayList<Node>()
        for (n in this.childNodesValue) {
            listNode.append(n.clone())
        }
        clone.childNodesValue = listNode
        clone.attributesValue = match (attributesValue) {
            case None => None
            case Some(v) => v.clone()
        }
        clone.siblingIndexInt = this.siblingIndexInt
        return clone
    }

    public override func shallowClone(): Document {
        var clone: Document = Document(baseUri())
        if (attributesValue != None) {
            clone.attributesValue = attributesValue().clone()
        }
        clone.documentOutputSettings = this.documentOutputSettings.clone()
        return clone
    }

    /*
     * Get the document's current output settings.
     *
     * @return the document's current output settings.
     */
    public func outputSettings(): DocumentOutputSettings {
        return documentOutputSettings
    }

    /*
     * Set the document's output settings.
     *
     * @param outputSettings new output settings.
     * @return this document, for chaining.
     */
    public func outputSettings(documentOutputSettings: DocumentOutputSettings): Document {
        this.documentOutputSettings = documentOutputSettings
        return this
    }

    public func quirksMode(): QuirksMode {
        return quirksModeValue
    }

    public func quirksMode(quirksModeValue: QuirksMode): Document {
        this.quirksModeValue = quirksModeValue
        return this
    }

    public operator func !=(that: Document): Bool {
        return !(this == that)
    }

    public operator func ==(that: Document): Bool {
        return refEq(this, that)
    }

    public func body(): Element {throw Exception()}
    public func parser(parserValue: Parser): Document {throw Exception()}
    public static func createShell(baseUri: String): Document {throw Exception()}
}

public enum QuirksMode <: Equatable<QuirksMode> & ToString {
    | noQuirks
    | quirks
    | limitedQuirks

    public operator func ==(that: QuirksMode): Bool {
        match ((this, that)) {
            case (noQuirks, noQuirks) => true
            case (quirks, quirks) => true
            case (limitedQuirks, limitedQuirks) => true
            case _ => false
        }
    }

    public operator func !=(that: QuirksMode): Bool {
        return !(this == that)
    }

    public func toString(): String {
        return match (this) {
            case noQuirks => "noQuirks"
            case quirks => "quirks"
            case limitedQuirks => "limitedQuirks"
        }
    }
}

public enum Syntax <: Equatable<Syntax> & ToString {
    | htmlSyntax
    | xmlSyntax

    public operator func ==(that: Syntax): Bool {
        match ((this, that)) {
            case (htmlSyntax, htmlSyntax) => true
            case (xmlSyntax, xmlSyntax) => true
            case _ => false
        }
    }

    public operator func !=(that: Syntax): Bool {
        return !(this == that)
    }

    public func toString(): String {
        return match (this) {
            case htmlSyntax => "htmlSyntax"
            case xmlSyntax => "xmlSyntax"
        }
    }
}

public class DocumentOutputSettings {
    private var escapeModeValue: EscapeMode = EscapeMode.base

    private var charsetValue: String = "UTF-8"

    // fast encoders for ascii and utf8
    var coreCharset: CoreCharset = CoreCharset.utf

    private var prettyPrintValue: Bool = true

    private var outlineValue: Bool = false

    private var indentAmountValue: Int64 = 1

    private var maxPaddingWidthValue: Int64 = 30

    private var syntaxValue: Syntax = Syntax.htmlSyntax

    public init() {}

    /*
     * Get the document's current HTML escape mode
     *
     * @return the document's current escape mode
     */
    public func escapeMode(): EscapeMode {
        return escapeModeValue
    }

    /*
     * Set the document's escape mode, which determines how characters are escaped when the output character set
     * does not support a given character:- using either a named or a numbered escape.
     *
     * @param escapeMode the new escape mode to use
     * @return the document's output settings, for chaining
     */
    public func escapeMode(escapeModeValue: EscapeMode): DocumentOutputSettings {
        this.escapeModeValue = escapeModeValue
        return this
    }

    /*
     * Get the document's current output charset
     *
     * @return the document's current charset.
     */
    public func charset(): String {
        return charsetValue
    }

    /*
     * Update the document's output charset.
     * just utf8 ascii
     *
     * @param charset the new charset (by name) to use.
     * @return the document's output settings, for chaining
     */
    public func charset(coreCharset: String): DocumentOutputSettings {
        this.coreCharset = CoreCharset.byName(coreCharset)
        this.charsetValue = match (coreCharset.toAsciiUpper()) {
            case "UTF-8" => "UTF-8"
            case "ASCII" => "ASCII"
            case _ => "UTF-8"
        }
        return this
    }

    func canEncode(c: Char): Bool {
        return match (charsetValue) {
            case "UTF-8" => true
            case "ASCII" => c.hashCode() < 0x80
            case _ => false
        }
    }

    /*
     * Get the document's current output syntax.
     *
     * @return current syntax
     */
    public func syntax(): Syntax {
        return syntaxValue
    }

    /*
     * Set the document's output syntax.
     *
     * @param syntax serialization syntax
     * @return the document's output settings, for chaining
     */
    public func syntax(syntaxValue: Syntax): DocumentOutputSettings {
        this.syntaxValue = syntaxValue
        return this
    }

    /*
     * Get if pretty printing is enabled. Default is true. If disabled, the HTML output methods will not re-format
     * the output, and the output will generally look like the input.
     *
     * @return if pretty printing is enabled.
     */
    public func prettyPrint(): Bool {
        return prettyPrintValue
    }

    /*
     * Enable or disable pretty printing.
     *
     * @param pretty new pretty print setting
     * @return this, for chaining
     */
    public func prettyPrint(prettyPrintValue: Bool): DocumentOutputSettings {
        this.prettyPrintValue = prettyPrintValue
        return this
    }

    /*
     * Get if outline mode is enabled. Default is false. If enabled, the HTML output methods will consider all tags as block.
     *
     * @return if outline mode is enabled.
     */
    public func outline(): Bool {
        return outlineValue
    }

    /*
     * Enable or disable HTML outline mode.
     *
     * @param outlineMode new outline setting
     * @return this, for chaining
     */
    public func outline(outlineMode: Bool): DocumentOutputSettings {
        outlineValue = outlineMode
        return this
    }

    /*
     * Get the current tag indent amount, used when pretty printing.
     *
     * @return the current indent amount
     */
    public func indentAmount(): Int64 {
        return indentAmountValue
    }

    /*
     * Set the indent amount for pretty printing
     *
     * @param indentAmount number of spaces to use for indenting each level.
     * @return this, for chaining
     */
    public func indentAmount(indentAmount: Int64): DocumentOutputSettings {
        Validate.isTrue(indentAmount >= 0)
        this.indentAmountValue = indentAmount
        return this
    }

    /*
     * Get the current max padding amount, used when pretty printing so very deeply nested nodes don't get insane padding amounts.
     *
     * @return the current indent amount
     */
    public func maxPaddingWidth(): Int64 {
        return maxPaddingWidthValue
    }

    /*
     * Set the max padding amount for pretty printing so very deeply nested nodes don't get insane padding amounts.
     *
     * @param maxPaddingWidth number of spaces to use for indenting each level of nested nodes.
     * @return this, for chaining
     */
    public func maxPaddingWidth(maxPaddingWidthValue: Int64): DocumentOutputSettings {
        Validate.isTrue(maxPaddingWidthValue >= -1)
        this.maxPaddingWidthValue = maxPaddingWidthValue
        return this
    }

    public func clone(): DocumentOutputSettings {
        var clone: DocumentOutputSettings = DocumentOutputSettings()

        // new charset and charset encoder
        clone.charsetValue = this.charsetValue
        clone.escapeModeValue = this.escapeModeValue
        clone.coreCharset = this.coreCharset
        clone.prettyPrintValue = this.prettyPrintValue
        clone.outlineValue = this.outlineValue
        clone.indentAmountValue = this.indentAmountValue
        clone.maxPaddingWidthValue = this.maxPaddingWidthValue
        clone.syntaxValue = this.syntaxValue

        // indentAmount, maxPaddingWidth, and prettyPrint are primitives so object.clone() will handle
        return clone
    }
}
