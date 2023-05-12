// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let tester = ParserSettingsTest()
    tester.caseSupport()
    tester.attributeCaseNormalization()
    tester.attributesCaseNormalization()
    0
}

@Test
public class ParserSettingsTest {
    @TestCase
    public func caseSupport(): Unit {
        let bothOn: ParseSettings = ParseSettings(true, true)
        let bothOff: ParseSettings = ParseSettings(false, false)
        let tagOn: ParseSettings = ParseSettings(true, false)
        let attrOn: ParseSettings = ParseSettings(false, true)

        @Assert("IMG", bothOn.normalizeTag("IMG"))
        @Assert("ID", bothOn.normalizeAttribute("ID"))

        @Assert("img", bothOff.normalizeTag("IMG"))
        @Assert("id", bothOff.normalizeAttribute("ID"))

        @Assert("IMG", tagOn.normalizeTag("IMG"))
        @Assert("id", tagOn.normalizeAttribute("ID"))

        @Assert("img", attrOn.normalizeTag("IMG"))
        @Assert("ID", attrOn.normalizeAttribute("ID"))
    }

    @TestCase
    public func attributeCaseNormalization(): Unit {
        let parseSettings: ParseSettings = ParseSettings(false, false)
        let normalizedAttribute: String = parseSettings.normalizeAttribute("HIDDEN")

        @Assert("hidden", normalizedAttribute)
    }

    @TestCase
    public func attributesCaseNormalization(): Unit {
        let parseSettings: ParseSettings = ParseSettings(false, false)
        let attributes: Attributes = Attributes()
        attributes.put("ITEM", "1")

        // let normalizedAttributes: Attributes = parseSettings.normalizeAttributes(attributes).getOrThrow()
        // @Assert("item", normalizedAttributes.asList().get(0).getOrThrow().getKey())
    }

    @TestCase
    public func settingCheck(): Unit {
        @Assert(false, ParseSettings.htmlDefault.preserveTagCase())
        @Assert(false, ParseSettings.htmlDefault.preserveAttributeCase())
        @Assert(true, ParseSettings.preserveCase.preserveTagCase())
        @Assert(true, ParseSettings.preserveCase.preserveAttributeCase())
    }
}