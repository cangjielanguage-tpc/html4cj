// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let doc: Document = Soup4cj.parse("<div>")
    var varBool: Bool = false
    try {
        doc.select(" ")
    } catch (e: SelectorParseException) {
        varBool = true
        @Assert("Could not parse query '': unexpected token at ''", e.message)
    }
    @Assert(true, varBool)

    return 0
}
