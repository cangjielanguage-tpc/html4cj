// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testXmlDecl_01_01(): Unit {
        let datas = XmlDeclaration("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang", true)
        let src = datas.nodeName()
        @Assert(12,src.toString().size)
    }

    @TestCase
    func testXmlDecl_01_02(): Unit {
        let datas = XmlDeclaration("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang", true)
        let src = datas.name()
        @Assert(40,src.toString().size)
    }

    @TestCase
    func testXmlDecl_01_03(): Unit {
        let datas = XmlDeclaration("你好仓颉！【】", false)
        let src = datas.name()
        @Assert(7,src.toString().size)
    }

    @TestCase
    func testXmlDecl_01_04(): Unit {
        let datas = XmlDeclaration("你好仓颉！【】", false)
        let src = datas.getWholeDeclaration()
        @Assert(0,src.toString().size)
    }

    @TestCase
    func testXmlDecl_01_05(): Unit {
        let datas = XmlDeclaration("你好仓颉！【】", false)
        let src = datas.toString()
        @Assert(11,src.toString().size)
    }

    @TestCase
    func testXmlDecl_01_06(): Unit {
        let datas = XmlDeclaration("你好仓颉！【】", false)
        let src = datas.clone()
        @Assert(11,src.toString().size)
    }
}
