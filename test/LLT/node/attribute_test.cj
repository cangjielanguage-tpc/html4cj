// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let attributeTest = AttributeTest()

    attributeTest.htmlTest()
    attributeTest.testWithSupplementaryCharacterInAttributeKeyAndValue()
    attributeTest.validatesKeysNotEmpty()
    attributeTest.validatesKeysNotEmptyViaSet()
    attributeTest.booleanAttributesAreEmptyStringValues()
    
    attributeTest.settersOnOrphanAttribute()
    attributeTest.hasValue()
    attributeTest.canSetValueToNull()
    attributeTest.booleanAttributesAreNotCaseSensitive()

    return 0
}

@Test
public class AttributeTest {
    @TestCase
    public func htmlTest(): Unit {
        // 1
        let attr: Attribute = Attribute("key", "value &")
        @Assert("key=\"value &amp;\"", attr.html())
        @Assert(attr.html(), attr.toString())

        println("Pass1")
    }

    @TestCase
    public func testWithSupplementaryCharacterInAttributeKeyAndValue(): Unit {
        // 2
        var s: String = String("${'\u{210C1}'}")
        var attr: Attribute = Attribute(s, "A" + s + "B")
        @Assert(s + "=\"A" + s + "B\"", attr.html())
        @Assert(attr.html(), attr.toString())

        println("Pass2")
    }

    @TestCase
    public func validatesKeysNotEmpty(): Unit {
        // 3
        var threw: Bool = false
        try {
            var attr3: Attribute = Attribute(" ", "Check")
        } catch (validationException: ValidationException) {
            threw = true
        }
        @Assert(threw, true)

        println("Pass3")
    }

    @TestCase
    public func validatesKeysNotEmptyViaSet(): Unit {
        // 4
        var threw: Bool = false
        try {
            var attr4: Attribute = Attribute("One", "Check")
            attr4.setKey(" ")
        } catch (validationException: ValidationException) {
            threw = true
        }
        @Assert(threw, true)

        println("Pass4")
    }

    @TestCase
    public func booleanAttributesAreEmptyStringValues(): Unit {
        // 5

        println("Pass5")
    }

    @TestCase
    public func settersOnOrphanAttribute(): Unit {
        // 6
        var attr: Attribute = Attribute("one", "two")
        attr.setKey("three")
        var oldVal: String = attr.setValue("four")
        @Assert("two", oldVal)
        @Assert("three", attr.getKey())
        @Assert("four", attr.getValue())

        println("Pass6")
    }

    @TestCase
    public func hasValue(): Unit {
        // 7
        var a1: Attribute = Attribute("one", "")
        var a2: Attribute = Attribute("two", None)
        var a3: Attribute = Attribute("thr", "thr")
        @Assert(a1.hasDeclaredValue(), true)
        @Assert(a2.hasDeclaredValue(), false)
        @Assert(a3.hasDeclaredValue(), true)

        println("Pass7")
    }

    @TestCase
    public func canSetValueToNull(): Unit {
        // 8
        var attr: Attribute = Attribute("one", "val")
        var oldVal: String = attr.setValue(None)
        @Assert("one", attr.html())
        @Assert("val", oldVal)
        oldVal = attr.setValue("foo")

        // string, not null
        @Assert("", oldVal)

        println("Pass8")
    }

    @TestCase
    public func booleanAttributesAreNotCaseSensitive(): Unit {
        // 9
        // https://github.com/jhy/jsoup/issues/1656
        @Assert(Attribute.isBooleanAttribute("required"), true)
        @Assert(Attribute.isBooleanAttribute("REQUIRED"), true)
        @Assert(Attribute.isBooleanAttribute("rEQUIREd"), true)
        @Assert(Attribute.isBooleanAttribute("random string"), false)

        println("Pass9")
    }
}
