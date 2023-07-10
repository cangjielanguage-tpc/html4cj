// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSoup4cj_02_01(): Unit {
        let html = "<!-- comment --><p><a href='foo'>One</a></p>"
        var src = Soup4cj.parseBodyFragment(html)
        @Assert(96,src.toString().size)
    }

    @TestCase
    func testSoup4cj_02_02(): Unit {
        let html = "你好仓颉！【】"
        var src = Soup4cj.parseBodyFragment(html)
        @Assert(56,src.toString().size)
    }

    @TestCase
    func testSoup4cj_02_03(): Unit {
        var src = Soup4cj.parseBodyFragment("")
        @Assert(44,src.toString().size)
    }

    @TestCase
    func testSoup4cj_02_04(): Unit {
        let html = "Hello Cang!@#$%^&*()_+:<>?|jie Lang"
        var src = Soup4cj.parseBodyFragment(html)
        @Assert(94,src.toString().size)
    }

    @TestCase
    func testSoup4cj_02_05(): Unit {
        let html = "<html><head><title>Doctype test</title></head><body></body></html>"
        var src = Soup4cj.parseBodyFragment(html)
        @Assert(76,src.toString().size)
    }
}
