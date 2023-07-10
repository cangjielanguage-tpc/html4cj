// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSelector_02_01(): Unit {
        let sc = Element("<package><meta>One</meta><opf:meta>Two</opf:meta></package>")
        let src = Selector.select("package", sc)
        @Assert(0,src.toString().size)
    }

    @TestCase
    func testSelector_02_02(): Unit {
        let sc = Element("<package><meta>One</meta><opf:meta>Two</opf:meta></package>")
        let src = Selector.selectFirst("meta", sc)
        @Assert(4,src.toString().size)
        @Assert(sc.toString().contains("<<package><meta>One</meta><opf:meta>Two</opf:meta></package>></<package><meta>One</meta><opf:meta>Two</opf:meta></package>>"),true)
    }

    @TestCase
    func testSelector_02_03(): Unit {
        let sc = Element("<div><p>Hello</p><p><b>there</b></p></div>")
        let src = Selector.select("b", sc)
        @Assert(0,src.toString().size)
    }

    @TestCase
    func testSelector_02_04(): Unit {
        let sc = Element("<div><p>Hello</p><p><b>there</b></p></div>")
        let src = Selector.selectFirst("p", sc)
        @Assert(4,src.toString().size)
        @Assert(sc.toString().contains("<<div><p>Hello</p><p><b>there</b></p></div>></<div><p>Hello</p><p><b>there</b></p></div>>"),true)
    }
}
