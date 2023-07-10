// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParseErrorGetErrorMessageTest {
    @TestCase
    func parseErrorGetErrorMessage01(): Unit {
        let html: String = "<p>One</p href='no'>\n<!DOCTYPE html>\n&arrgh;<font />&#33 &amp &#xD800;<br /></div><foo"
        let parser: Parser = Parser.htmlParser().setTrackErrors(500)
        Soup4cj.parse(html, "http://example.com", parser)
        let errors: ParseErrorList = parser.getErrors()
        @Assert(9, errors.size)
        @Assert("Attributes incorrectly present on end tag [/p]", errors[0].getErrorMessage())
        @Assert("Unexpected Doctype token [<!doctype html>] when in state [InBody]", errors[1].getErrorMessage())
        @Assert("Invalid character reference: invalid named reference [arrgh]", errors[2].getErrorMessage())
        @Assert("Tag [font] cannot be self closing; not a void tag", errors[3].getErrorMessage())
        @Assert("Invalid character reference: missing semicolon on [&#33]", errors[4].getErrorMessage())
        @Assert("Invalid character reference: missing semicolon on [&amp]", errors[5].getErrorMessage())
        @Assert("Invalid character reference: character [55296] outside of valid range", errors[6].getErrorMessage())
        @Assert("Unexpected EndTag token [</div>] when in state [InBody]", errors[7].getErrorMessage())
        @Assert("Unexpectedly reached end of file (EOF) in input state [TagName]", errors[8].getErrorMessage())
    }

    @TestCase
    func parseErrorGetErrorMessage02(): Unit {
        let html: String = "<p>One</p href='no'>\n<!DOCTYPE html>\n&arrgh;<font /><br /><foo"
        let parser: Parser = Parser.htmlParser().setTrackErrors(3)
        parser.parseInput(html, "http://example.com")
        let errors: ParseErrorList = parser.getErrors()
        @Assert(3, errors.size)
        @Assert("Attributes incorrectly present on end tag [/p]", errors[0].getErrorMessage())
        @Assert("Unexpected Doctype token [<!doctype html>] when in state [InBody]", errors[1].getErrorMessage())
        @Assert("Invalid character reference: invalid named reference [arrgh]", errors[2].getErrorMessage())
    }

    @TestCase
    func parseErrorGetErrorMessage03(): Unit {
        let html: String = "<p>One</p href='no'>&arrgh;<font /><br /><foo"
        let parser: Parser = Parser.htmlParser()
        Soup4cj.parse(html, "http://example.com", parser)
        let errors: ParseErrorList = parser.getErrors()
        @Assert(0, errors.size)
    }
}
