// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import collection.HashMap
from std import collection.ArrayList
from std import collection.HashMapIterator

main(): Int64 {
    if (testAttributes1() != 0) {
        return 1
    }
    if (testAttributes2() != 0) {
        return 1
    }
    if (testAttributes3() != 0) {
        return 1
    }
    if (testAttributes4() != 0) {
        return 1
    }
    if (testAttributes5() != 0) {
        return 1
    }
    if (testAttributes6() != 0) {
        return 1
    }
    if (testAttributes7() != 0) {
        return 1
    }
    if (testAttributes8() != 0) {
        return 1
    }
    if (testAttributes9() != 0) {
        return 1
    }
    if (testAttributes10() != 0) {
        return 1
    }
    if (testAttributes11() != 0) {
        return 1
    }
    if (testAttributes12() != 0) {
        return 1
    }
    if (testAttributes13() != 0) {
        return 1
    }
    if (testAttributes14() != 0) {
        return 1
    }
    if (testAttributes15() != 0) {
        return 1
    }
    if (testAttributes16() != 0) {
        return 1
    }
    if (testAttributes17() != 0) {
        return 1
    }
    if (testAttributes18() != 0) {
        return 1
    }
    if (testAttributes19() != 0) {
        return 1
    }

    return 0
}

func testAttributes1(): Int64 {
    // 1
    var attributes1: Attributes = Attributes()
    attributes1.put("Tot", "a&p")
    attributes1.put("Hello", "There")
    attributes1.put("data-name", "Jsoup")
    if (attributes1.size() != 3) {
        return 1
    }
    if (!attributes1.hasKey("Tot")) {
        return 1
    }
    if (!attributes1.hasKey("Hello")) {
        return 1
    }
    if (!attributes1.hasKey("data-name")) {
        return 1
    }
    if (attributes1.hasKey("tot")) {
        return 1
    }
    if (!attributes1.hasKeyIgnoreCase("tot")) {
        return 1
    }
    if (!attributes1.getIgnoreCase("hEllo").equals("There")) {
        return 1
    }
    var dataset1: HashMap<String, ?String> = attributes1.dataset()
    if (dataset1.size != 1) {
        return 1
    }
    if (!dataset1.get("name").getOrThrow().getOrThrow().equals("Jsoup")) {
        return 1
    }
    if (!attributes1.get("tot").equals("")) {
        return 1
    }
    if (!attributes1.get("Tot").equals("a&p")) {
        return 1
    }
    if (!attributes1.getIgnoreCase("tot").equals("a&p")) {
        return 1
    }
    if (!attributes1.html().equals(" Tot=\"a&amp;p\" Hello=\"There\" data-name=\"Jsoup\"")) {
        return 1
    }
    if (!attributes1.html().equals(attributes1.toString())) {
        return 1
    }
    println("Pass1")

    return 0
}

func testAttributes2(): Int64 {
    // 2
    var attributes2: Attributes = Attributes()
    attributes2.put("Tot", "a&p")
    attributes2.put("Hello", "There")
    attributes2.put("data-name", "Jsoup")
    if (!attributes2.hasKey("Tot")) {
        return 1
    }
    var iterator2: AttributesIterator = (attributes2.iterator() as AttributesIterator).getOrThrow()
    var attr2: Attribute = iterator2.next().getOrThrow()
    if (!attr2.getKey().equals("Tot")) {
        return 1
    }
    attr2 = iterator2.next().getOrThrow()
    if (!attr2.getKey().equals("Hello")) {
        return 1
    }
    if (!attr2.getValue().equals("There")) {
        return 1
    }
    if (!attributes2.get("Hello").equals("There")) {
        return 1
    }
    println("Pass2")

    return 0
}

func testAttributes3(): Int64 {
    // 3
    // TODO
    println("Pass3")

    return 0
}

func testAttributes4(): Int64 {
    // 4
    // TODO
    println("Pass4")

    return 0
}

func testAttributes5(): Int64 {
    // 5
    // TODO
    println("Pass5")

    return 0
}

func testAttributes6(): Int64 {
    // 6
    // TODO
    println("Pass6")

    return 0
}

func testAttributes7(): Int64 {
    // 7
    // TODO
    println("Pass7")

    return 0
}

func testAttributes8(): Int64 {
    // 8
    // TODO
    println("Pass8")

    return 0
}

func testAttributes9(): Int64 {
    // 9
    // TODO
    println("Pass9")

    return 0
}

func testAttributes10(): Int64 {
    // 10
    // TODO
    println("Pass10")

    return 0
}

func testAttributes11(): Int64 {
    // 11
    // TODO
    println("Pass11")

    return 0
}

func testAttributes12(): Int64 {
    // 12
    // TODO
    println("Pass12")

    return 0
}

func testAttributes13(): Int64 {
    // 13
    // TODO
    println("Pass13")

    return 0
}

func testAttributes14(): Int64 {
    // 14
    // TODO
    println("Pass14")

    return 0
}

func testAttributes15(): Int64 {
    // 15
    // TODO
    println("Pass15")

    return 0
}

func testAttributes16(): Int64 {
    // 16
    // TODO
    println("Pass16")

    return 0
}

func testAttributes17(): Int64 {
    // 17
    // TODO
    println("Pass17")

    return 0
}

func testAttributes18(): Int64 {
    // 18
    // TODO
    println("Pass18")

    return 0
}

func testAttributes19(): Int64 {
    // 19
    // TODO
    println("Pass19")

    return 0
}
