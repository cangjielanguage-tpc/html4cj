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
    var attributes3: Attributes = Attributes()
    attributes3.put("Tot", "a&p")
    attributes3.put("Hello", "There")
    if (attributes3.hasKey("Foo")) {
        return 1
    }
    var iterator3: AttributesIterator = (attributes3.iterator() as AttributesIterator).getOrThrow()
    var attr3: Attribute = iterator3.next().getOrThrow()
    attr3.setKey("Foo")
    attr3 = iterator3.next().getOrThrow()
    attr3.setKey("Bar")
    attr3.setValue("Qux")
    if (!attributes3.get("Foo").equals("a&p")) {
        return 1
    }
    if (!attributes3.get("Bar").equals("Qux")) {
        return 1
    }
    if (attributes3.hasKey("Tot")) {
        return 1
    }
    if (attributes3.hasKey("Hello")) {
        return 1
    }
    println("Pass3")

    return 0
}

func testAttributes4(): Int64 {
    // 4
    var attributes4: Attributes = Attributes()
    attributes4.put("Tot", "1")
    attributes4.put("Hello", "2")
    attributes4.put("data-name", "3")
    var senn4: Int64 = 0
    for (attribute in attributes4) {
        senn4++
        if (!senn4.toString().equals(attribute.getValue())) {
            return 1
        }
    }
    if (senn4 != 3) {
        return 1
    }
    println("Pass4")

    return 0
}

func testAttributes5(): Int64 {
    // 5
    var attributes5: Attributes = Attributes()
    var datas5: Array<Array<String>> = [["Tot", "raul"], ["Hello", "pismuth"], ["data-name", "Jsoup"]]
    for (atts5 in datas5) {
        attributes5.put(atts5[0], atts5[1])
    }
    var iterator5: AttributesIterator = (attributes5.iterator() as AttributesIterator).getOrThrow()
    if (iterator5.next() == None) {
        return 1
    }
    var i5: Int64 = 0
    for (attribute in attributes5) {
        if (!attribute.getKey().equals(datas5[i5][0])) {
            return 1
        }
        if (!attribute.getValue().equals(datas5[i5][1])) {
            return 1
        }
        i5++
    }
    if (datas5.size != i5) {
        return 1
    }
    println("Pass5")

    return 0
}

func testAttributes6(): Int64 {
    // 6
    var attributes6: Attributes = Attributes()
    attributes6.put("One", "One")
    attributes6.put(Attributes.internalKey("baseUri"), "example.com")
    attributes6.put("Two", "Two")
    attributes6.put(Attributes.internalKey("another"), "example.com")
    var iterator6: AttributesIterator = (attributes6.iterator() as AttributesIterator).getOrThrow()
    var attribute6_1: ?Attribute = iterator6.next()
    if (attribute6_1 == None) {
        return 1
    }
    if (!attribute6_1.getOrThrow().getKey().equals("One")) {
        return 1
    }
    var attribute6_2: ?Attribute = iterator6.next()
    if (attribute6_2 == None) {
        return 1
    }
    if (!attribute6_2.getOrThrow().getKey().equals("Two")) {
        return 1
    }
    var attribute6_3: ?Attribute = iterator6.next()
    if (attribute6_3 != None) {
        return 1
    }
    var seen6: Int64 = 0
    for (attribute in attributes6) {
        seen6++
    }
    if (seen6 != 2) {
        return 1
    }
    println("Pass6")

    return 0
}

func testAttributes7(): Int64 {
    // 7
    var attributes7: Attributes = Attributes()
    attributes7.put("One", "One")
    attributes7.put(Attributes.internalKey("baseUri"), "example.com")
    attributes7.put("Two", "Two")
    attributes7.put(Attributes.internalKey("another"), "example.com")
    var attributesList7: ArrayList<Attribute> = attributes7.asList()
    if (attributesList7.size != 2) {
        return 1
    }
    if (!attributesList7.get(0).getOrThrow().getKey().equals("One")) {
        return 1
    }
    if (!attributesList7.get(1).getOrThrow().getKey().equals("Two")) {
        return 1
    }
    println("Pass7")

    return 0
}

func testAttributes8(): Int64 {
    // 8
    var attributes8: Attributes = Attributes()
    attributes8.put("One", "One");
    attributes8.put(Attributes.internalKey("baseUri"), "example.com")
    attributes8.put("Two", "Two");
    attributes8.put(Attributes.internalKey("another"), "example.com")
    if (!attributes8.html().equals(" One=\"One\" Two=\"Two\"")) {
        return 1
    }
    println("Pass8")

    return 0
}

func testAttributes9(): Int64 {
    // 9
    var attributes9: Attributes = Attributes()
    var iterator9: AttributesIterator = (attributes9.iterator() as AttributesIterator).getOrThrow()
    if (iterator9.next() != None) {
        return 1
    }
    println("Pass9")

    return 0
}

func testAttributes10(): Int64 {
    // 10
    var attributes10: Attributes = Attributes()
    attributes10.put("Tot", "a&p")
    attributes10.put("tot", "one")
    attributes10.put("Hello", "There")
    attributes10.put("hello", "There")
    attributes10.put("data-name", "Jsoup")
    if (attributes10.size() != 5) {
        return 1
    }
    attributes10.remove("Tot")
    attributes10.remove("Hello")
    if (attributes10.size() != 3) {
        return 1
    }
    if (!attributes10.hasKey("tot")) {
        return 1
    }
    if (attributes10.hasKey("Tot")) {
        return 1
    }
    println("Pass10")

    return 0
}

func testAttributes11(): Int64 {
    // 11
    var attributes11: Attributes = Attributes()
    attributes11.put("a", "a")
    for (attribute in attributes11) {
        attribute.setKey("b")
    }
    if (attributes11.hasKey("a")) {
        return 1
    }
    if (!attributes11.hasKey("b")) {
        return 1
    }
    println("Pass11")

    return 0
}

func testAttributes12(): Int64 {
    // 12
    var attributes12: Attributes = Attributes()
    attributes12.put("a", "a")
    attributes12.put("B", "b")
    attributes12.put("c", None)
    if (!attributes12.hasDeclaredValueForKey("a")) {
        return 1
    }
    if (attributes12.hasDeclaredValueForKey("A")) {
        return 1
    }
    if (!attributes12.hasDeclaredValueForKeyIgnoreCase("A")) {
        return 1
    }
    if (attributes12.hasDeclaredValueForKey("c")) {
        return 1
    }
    if (attributes12.hasDeclaredValueForKey("C")) {
        return 1
    }
    if (attributes12.hasDeclaredValueForKeyIgnoreCase("C")) {
        return 1
    }
    println("Pass12")

    return 0
}

func testAttributes13(): Int64 {
    // 13
    var attributes13: Attributes = Attributes()
    attributes13.put("One", "One")
    attributes13.put("Two", "Two")
    if (attributes13.size() != 2) {
        return 1
    }
    attributes13.put(Attributes.internalKey("baseUri"), "example.com")
    attributes13.put(Attributes.internalKey("another"), "example.com")
    attributes13.put(Attributes.internalKey("last"), "example.com")
    attributes13.remove(Attributes.internalKey("last"))
    if (attributes13.size() != 4) {
        return 1
    }
    if (attributes13.asList().size != 2) {
        return 1
    }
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
    var attributes15: Attributes = Attributes()
    attributes15.put("key", None)
    var attribute15: Attribute = attributes15.iterator().next().getOrThrow()
    if (!attribute15.html().equals("key")) {
        return 1
    }
    if (!attributes15.html().equals(" key")) {
        return 1
    }
    println("Pass15")

    return 0
}

func testAttributes16(): Int64 {
    // 16
    var attributes16: Attributes = Attributes()
    attributes16.put("checked", "");
    var attribute16: Attribute = attributes16.iterator().next().getOrThrow()
    if (!attribute16.html().equals("checked")) {
        return 1
    }
    if (!attributes16.html().equals(" checked")) {
        return 1
    }
    println("Pass16")

    return 0
}

func testAttributes17(): Int64 {
    // 17
    var attributes17: Attributes = Attributes()
    attributes17.put("checked", "CHECKED")
    var attribute17: Attribute = attributes17.iterator().next().getOrThrow()
    if (!attribute17.html().equals("checked")) {
        return 1
    }
    if (!attributes17.html().equals(" checked")) {
        return 1
    }
    println("Pass17")

    return 0
}

func testAttributes18(): Int64 {
    // 18
    var attributes18: Attributes = Attributes().add("Key1", "Val1").add("Key2", "Val2").add("Key3", None)
    var attributes18_1: Attributes = Attributes().add("Key1", "Val1").add("Key2", "Val2").add("Key3", None)
    var attributes18_2: Attributes = Attributes().add("Key2", "Val2").add("Key3", None).add("Key1", "Val1")
    var attributes18_3: Attributes = Attributes().add("Key1", "Val1").add("Key2", "Val2").add("Key3", None).add(
        "Key4",
        "Val4"
    )
    if (!attributes18.clone().equals(attributes18)) {
        return 1
    }
    if (!attributes18.equals(attributes18_1)) {
        return 1
    }
    if (!attributes18_1.equals(attributes18_1)) {
        return 1
    }
    if (!attributes18.equals(attributes18_2)) {
        return 1
    }
    if (!attributes18_1.equals(attributes18_2)) {
        return 1
    }
    if (!attributes18_2.equals(attributes18_2)) {
        return 1
    }
    if (!attributes18_2.clone().equals(attributes18_2)) {
        return 1
    }
    if (!attributes18_3.equals(attributes18_3)) {
        return 1
    }
    if (!attributes18_3.clone().equals(attributes18_3)) {
        return 1
    }
    if (attributes18.equals(attributes18_3)) {
        return 1
    }
    println("Pass18")

    return 0
}

func testAttributes19(): Int64 {
    // 19
    var attributes19: Attributes = Attributes().add("Key1", "Val1").add("Key2", "Val2").add("Key3", None)
    var attributes19_1: Attributes = attributes19.clone()
    if (attributes19_1.size() != 3) {
        return 1
    }
    if (!attributes19_1.get("Key2").equals("Val2")) {
        return 1
    }
    if (!attributes19_1.equals(attributes19)) {
        return 1
    }
    attributes19_1.add("Key4", "Val4")
    if (attributes19_1.size() != 4) {
        return 1
    }
    if (attributes19.size() != 3) {
        return 1
    }
    if (attributes19_1.equals(attributes19)) {
        return 1
    }
    println("Pass19")

    return 0
}
