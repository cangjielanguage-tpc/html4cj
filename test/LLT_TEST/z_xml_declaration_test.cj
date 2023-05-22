package soup4cj

@Test
public class XmlDeclarationTest {
    private static let charsetUtf8: String = "UTF-8"

    @TestCase
    public func initTest(): Unit {
        // 1
        var xmlCharsetUTF8: String = "<?xml version=\"1.0\" encoding=\"" + charsetUtf8 + "\"?>\n" + "<root>\n" +
            " node\n" + "</root>"
        var xmlDeclaration: XmlDeclaration = XmlDeclaration(xmlCharsetUTF8, false)
        @Assert(xmlDeclaration.nodeName(), "#declaration")
        // @Assert(xmlDeclaration.name(), "xml")
        println(xmlDeclaration.name())
        println(xmlDeclaration.attr("encoding"))
        println(xmlDeclaration.getWholeDeclaration())

        println("Pass1")
    }
}
