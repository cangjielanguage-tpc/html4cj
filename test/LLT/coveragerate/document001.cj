// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var bool1: Bool = QuirksMode.noQuirks == QuirksMode.noQuirks
    var bool2: Bool = QuirksMode.quirks == QuirksMode.quirks
    var bool3: Bool = QuirksMode.limitedQuirks == QuirksMode.limitedQuirks
    var bool4: Bool = QuirksMode.limitedQuirks != QuirksMode.quirks

    var bool5: Bool = Syntax.htmlSyntax == Syntax.htmlSyntax
    var bool6: Bool = Syntax.xmlSyntax == Syntax.xmlSyntax
    var bool7: Bool = Syntax.xmlSyntax != Syntax.htmlSyntax
    if (!bool1) {
        return 1
    }
    if (!bool2) {
        return 2
    }
    if (!bool3) {
        return 3
    }
    if (!bool4) {
        return 4
    }
    if (!bool5) {
        return 5
    }
    if (!bool6) {
        return 6
    }
    if (!bool7) {
        return 7
    }
    var documentOutputSettings: DocumentOutputSettings = DocumentOutputSettings()
    documentOutputSettings.escapeMode(EscapeMode.xhtml)
    documentOutputSettings.canEncode('a')
    documentOutputSettings.syntax(Syntax.htmlSyntax)
    documentOutputSettings.prettyPrint(true)
    if (!documentOutputSettings.prettyPrint()) {
        return 8
    }
    documentOutputSettings.outline(true)
    if (!documentOutputSettings.outline()) {
        return 9
    }
    documentOutputSettings.indentAmount(10)
    if (documentOutputSettings.indentAmount() != 10) {
        return 10
    }
    documentOutputSettings.maxPaddingWidth(10)
    if (documentOutputSettings.maxPaddingWidth() != 10) {
        return 11
    }
    documentOutputSettings.charset("UTF-8")
    if (!documentOutputSettings.charset().equals("UTF-8")) {
        return 12
    }
    documentOutputSettings.clone()

    return 0
}
