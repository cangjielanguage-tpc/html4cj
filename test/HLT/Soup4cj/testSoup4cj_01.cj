// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSoup4cj_01_01(): Unit {
        let html = "<!-- comment --><p><a href='foo'>One</a></p>"
        var src = Soup4cj.parseBodyFragment(html, "http://example.com")
        @Assert(96,src.toString().size)
    }

    @TestCase
    func testSoup4cj_01_02(): Unit {
        let html = "你好仓颉！【】"
        var src = Soup4cj.parseBodyFragment(html, "http://example.com")
        @Assert(56,src.toString().size)
    }

    @TestCase
    func testSoup4cj_01_03(): Unit {
        var src = Soup4cj.parseBodyFragment("", "http://example.com")
        @Assert(44,src.toString().size)
    }

    @TestCase
    func testSoup4cj_01_04(): Unit {
        let html = "<!-- comment --><p><a href='foo'>One</a></p>"
        var src = Soup4cj.parseBodyFragment(html, "你好仓颉！【】")
        @Assert(96,src.toString().size)
    }

    @TestCase
    func testSoup4cj_01_05(): Unit {
        var src = Soup4cj.parseBodyFragment("", "http://example.com")
        @Assert(44,src.toString().size)
    }

    @TestCase
    func testSoup4cj_01_06(): Unit {
        var src = Soup4cj.parseBodyFragment("", "Hello Cang!@#$%^&*()_+:<>?|jie Lang")
        @Assert(44,src.toString().size)
    }
}
