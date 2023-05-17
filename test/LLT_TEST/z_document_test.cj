package soup4cj

@Test
public class DocumentTest {}

@Test
public class QuirksModeTest {
    @TestCase
    public func initTest(): Unit {
        // 1
        var quirksMode1: QuirksMode = QuirksMode.noQuirks
        var quirksMode2: QuirksMode = QuirksMode.quirks
        var quirksMode3: QuirksMode = QuirksMode.limitedQuirks
        @Assert("noQuirks", quirksMode1.toString())
        @Assert("quirks", quirksMode2.toString())
        @Assert("limitedQuirks", quirksMode3.toString())
        @Assert(true, quirksMode1 != quirksMode2)
        @Assert(true, quirksMode1 != quirksMode3)
        @Assert(true, quirksMode2 != quirksMode3)
        @Assert(false, quirksMode3 == quirksMode2)
        @Assert(false, quirksMode3 == quirksMode1)
        @Assert(false, quirksMode2 == quirksMode1)

        println("Pass1")
    }
}

@Test
public class SyntaxTest {
    @TestCase
    public func initTest(): Unit {
        // 1
        var syntax1: Syntax = Syntax.htmlSyntax
        var syntax2: Syntax = Syntax.xmlSyntax
        @Assert("htmlSyntax", syntax1.toString())
        @Assert("xmlSyntax", syntax2.toString())
        @Assert(true, syntax1 != syntax2)
        @Assert(false, syntax2 == syntax1)

        println("Pass1")
    }
}

@Test
public class DocumentOutputSettingsTest {
    
    @TestCase
    public func initTest(): Unit {
        // 1
        var documentOutputSettings: DocumentOutputSettings = DocumentOutputSettings()
        @Assert(EscapeMode.base == documentOutputSettings.escapeMode(), true)
        documentOutputSettings.escapeMode(EscapeMode.xhtml)
        @Assert(EscapeMode.xhtml == documentOutputSettings.escapeMode(), true)
        @Assert("UTF-8", documentOutputSettings.charset())
        documentOutputSettings.charset("ASCII")
        @Assert("ASCII", documentOutputSettings.charset())
        @Assert(true, documentOutputSettings.canEncode('a'))
        @Assert(Syntax.htmlSyntax, documentOutputSettings.syntax())
        documentOutputSettings.syntax(Syntax.xmlSyntax)
        @Assert(Syntax.xmlSyntax, documentOutputSettings.syntax())
        @Assert(true, documentOutputSettings.prettyPrint())
        documentOutputSettings.prettyPrint(false)
        @Assert(false, documentOutputSettings.prettyPrint())
        @Assert(false, documentOutputSettings.outline())
        documentOutputSettings.outline(true)
        @Assert(true, documentOutputSettings.outline())
        @Assert(1, documentOutputSettings.indentAmount())
        documentOutputSettings.indentAmount(10)
        @Assert(10, documentOutputSettings.indentAmount())
        @Assert(30, documentOutputSettings.maxPaddingWidth())
        documentOutputSettings.maxPaddingWidth(10)
        @Assert(10, documentOutputSettings.maxPaddingWidth())
        var documentOutputSettings1: DocumentOutputSettings = documentOutputSettings.clone()

        println("Pass1")
    }
}
