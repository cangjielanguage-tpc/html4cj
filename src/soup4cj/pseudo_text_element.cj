package soup4cj

public class PseudoTextElement <: Element {
    public init(tag: Tag, baseUri: String, attributes: Attributes) {
        super(tag, baseUri, attributes)
    }

    protected override func outerHtmlHead(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {}

    protected override func outerHtmlTail(accum: StringBuilder, depth: Int64, out: DocumentOutputSettings): Unit {}
}
