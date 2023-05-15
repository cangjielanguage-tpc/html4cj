package soup4cj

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

    public override func toString(): String {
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

    public override func toString(): String {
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
