package soup4cj

class XmlTreeBuilder <: TreeBuilder {
    init() {}

    protected override func newInstance(): XmlTreeBuilder {
        return XmlTreeBuilder()
    }

    protected override func defaultSettings(): ParseSettings {
        return ParseSettings.htmlDefault
    }

    protected override func parseFragment(inputFragment: String, context: ?Element, baseUri: String, parser: Parser): ArrayList<Node> {
        throw Exception()
    }

    protected func process(token: Token): Bool {
        throw Exception()
    }

    func parseFragment(inputFragment: String, baseUri: String, parser: Parser): ArrayList<Node> {
        throw Exception()
    }
}
