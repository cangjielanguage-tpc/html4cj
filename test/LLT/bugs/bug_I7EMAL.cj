// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from html4cj import html4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    var element: Element = Element("P")
    var varBool: Bool = false
    try {
        element.tagName(" ")
    } catch (e: Exception) {
        varBool = true
        @Assert("String must not be empty", e.message)
    }
    @Assert(true, varBool)

    return 0
}
