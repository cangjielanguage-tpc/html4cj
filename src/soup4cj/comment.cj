package soup4cj

/*
 * A comment node.
 */
public class Comment <: LeafNode {
    /*
     * Create a new comment node.
     *
     * @param data The contents of the comment
     */
    public init(text: String) {
        super(text)
    }

    public override func nodeName(): String {
        return "#comment"
    }

    /*
     * Get the contents of the comment.
     *
     * @return comment content
     */
    public func getData(): String {
        return coreValue()
    }

    public func setData(data: String): Comment {
        coreValue(data)
        return this
    }

    protected override func outerHtmlHead(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {
        if (out.prettyPrint()) {
            if ((siblingIndex() == 0 && parentNodeAll.instanceof<Element>() &&
                parentNodeAll.instanceget<Element>().tag().formatAsBlock()) || out.outline()) {
                indent(accum, depth, out)
            }
        }
        accum.append("<!--").append(getData()).append("-->")
    }

    protected override func outerHtmlTail(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {}

    public func toString(): String {
        return outerHtml()
    }

    public override func clone(): Comment {
        return (super.clone() as Comment)()
    }

    /*
     * Check if this comment looks like an XML Declaration.
     *
     * @return true if it looks like, maybe, it's an XML Declaration.
     */
    public func isXmlDeclaration(): Bool {
        var data: String = getData()
        return isXmlDeclarationData(data)
    }

    private static func isXmlDeclarationData(data: String): Bool {
        return (data.size > 1 && (data.startsWith("!") || data.startsWith("?")))
    }
}
