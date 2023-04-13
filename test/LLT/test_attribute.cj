// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    if (testAttribute1() != 0) {
        return 1
    }
    if (testAttribute2() != 0) {
        return 1
    }
    if (testAttribute3() != 0) {
        return 1
    }
    if (testAttribute4() != 0) {
        return 1
    }
    if (testAttribute5() != 0) {
        return 1
    }
    if (testAttribute6() != 0) {
        return 1
    }
    if (testAttribute7() != 0) {
        return 1
    }
    if (testAttribute8() != 0) {
        return 1
    }
    if (testAttribute9() != 0) {
        return 1
    }

    return 0
}

func testAttribute1(): Int64 {
    // 1
    var attr: Attribute = Attribute("key", "value &")
    if (!attr.html().equals("key=\"value &amp;\"")) {
        return 1
    }
    if (!attr.toString().equals(attr.html())) {
        return 1
    }
    println("Pass1")

    return 0
}

func testAttribute2(): Int64 {
    // 2
    var s2: String = String("\u{210C1}")
    var attr2: Attribute = Attribute(s2, "A" + s2 + "B")
    if (!attr2.html().equals(s2 + "=\"A" + s2 + "B\"")) {
        return 1
    }
    if (!attr2.toString().equals(attr2.html())) {
        return 1
    }
    println("Pass2")

    return 0
}

func testAttribute3(): Int64 {
    // 3
    try {
        var attr3: Attribute = Attribute(" ", "Check")
        return 1
    } catch (validationException: ValidationException) {
        if (!validationException.toString().equals("Exception: Object must not be null")) {
            return 1
        }
    }
    println("Pass3")

    return 0
}

func testAttribute4(): Int64 {
    // 4
    try {
        var attr4: Attribute = Attribute("One", "Check")
        attr4.setKey(" ")
        return 1
    } catch (validationException: ValidationException) {
        if (!validationException.toString().equals("Exception: Object must not be null")) {
            return 1
        }
    }
    println("Pass4")

    return 0
}

func testAttribute5(): Int64 {
    // 5
    // TODO
    println("Pass5")

    return 0
}

func testAttribute6(): Int64 {
    // 6
    var attr6: Attribute = Attribute("one", "two")
    attr6.setKey("three")
    var oldVal6: String = attr6.setValue("four")
    if (!oldVal6.equals("two")) {
        return 1
    }
    if (!attr6.getKey().equals("three")) {
        return 1
    }
    if (!attr6.getValue().equals("four")) {
        return 1
    }
    if (attr6.parent != None) {
        return 1
    }
    println("Pass6")

    return 0
}

func testAttribute7(): Int64 {
    // 7
    var attribute7: Attribute = Attribute("one", "")
    var attribute7_1: Attribute = Attribute("two", None)
    var attribute7_2: Attribute = Attribute("thr", "thr")
    if (!attribute7.hasDeclaredValue()) {
        return 1
    }
    if (attribute7_1.hasDeclaredValue()) {
        return 1
    }
    if (!attribute7_2.hasDeclaredValue()) {
        return 1
    }
    println("Pass7")

    return 0
}

func testAttribute8(): Int64 {
    // 8
    var attr8: Attribute = Attribute("one", "val")
    var oldVal8: String = attr8.setValue(None)
    if (!attr8.html().equals("one")) {
        return 1
    }
    if (!oldVal8.equals("val")) {
        return 1
    }
    oldVal8 = attr8.setValue("foo")
    if (!oldVal8.equals("")) {
        return 1
    }
    println("Pass8")

    return 0
}

func testAttribute9(): Int64 {
    // 9
    if (!Attribute.isBooleanAttribute("required")) {
        return 1
    }
    if (!Attribute.isBooleanAttribute("REQUIRED")) {
        return 1
    }
    if (!Attribute.isBooleanAttribute("rEQUIREd")) {
        return 1
    }
    if (Attribute.isBooleanAttribute("random string")) {
        return 1
    }

    // TODO
    println("Pass9")

    return 0
}
