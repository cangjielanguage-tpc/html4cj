// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testParser_01_01(): Unit {
        var doc = Parser.htmlParser()
        let html = "<p>One</p href='no'>\n<!DOCTYPE html>\n&arrgh;<font /><br /><foo"
        let src = doc.parseInput(html, "http://example.com")
        @Assert(88,src.toString().size)
    }

    @TestCase
    func testParser_01_02(): Unit {
        var doc = Parser.htmlParser()
        let src = doc.parseInput("", "http://example.com")
        @Assert(44,src.toString().size)
    }

    @TestCase
    func testParser_01_03(): Unit {
        var doc = Parser.htmlParser()
        let html = "<p>One</p href='no'>\n<!DOCTYPE html>\n&arrgh;<font /><br /><foo"
        let src = doc.parseInput(html, "")
        @Assert(88,src.toString().size)
    }

    @TestCase
    func testParser_01_04(): Unit {
        var doc = Parser.htmlParser()
        let html = "<!doctype html><html><head><title>Doctype test</title></head><body></body></html>"
        let src = doc.parseInput(html, "你好仓颉！【】")
        @Assert(92,src.toString().size)
    }

    @TestCase
    func testParser_01_05(): Unit {
        var doc = Parser.htmlParser()
        let html = "Hello Cang!@#$%^&*()_+:<>?|jie Lang"
        let src = doc.parseInput(html, "你好仓颉！【】")
        @Assert(94,src.toString().size)
    }
}
