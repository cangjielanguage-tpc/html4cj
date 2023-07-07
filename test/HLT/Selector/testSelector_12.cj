// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testSelector_12_01(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[title$=im]")
        @Assert(50,src.toString().size)
        @Assert(sc.toString().contains("<div data-name=\"with spaces\"></div>"),true)
    }

    @TestCase
    func testSelector_12_02(): Unit {
        let dic = "<div Title=Foo /><div Title=Bar /><div Style=Qux /><div title=Balim /><div title=SLIM />" +
            "<div data-name='with spaces'/>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[title$=im]").getOrThrow()
        @Assert(25,src.toString().size)
        @Assert(sc.toString().contains("<div style=\"Qux\"></div>"),true)
    }

    @TestCase
    func testSelector_12_03(): Unit {
        let dic = "<p Class='SomeText AnotherText'>One</p>"
        let sc = Soup4cj.parse(dic)
        let src = sc.select("[class$=AnotherText]")
        @Assert(39,src.toString().size)
        @Assert(sc.toString().contains("SomeText AnotherText"),true)
    }

    @TestCase
    func testSelector_12_04(): Unit {
        let dic = "<p Class='SomeText AnotherText'>One</p>"
        let sc = Soup4cj.parse(dic)
        let src = sc.selectFirst("[class$=AnotherText]").getOrThrow()
        @Assert(39,src.toString().size)
        @Assert(sc.toString().contains("<p class=\"SomeText AnotherText\">One</p>"),true)
    }
}
