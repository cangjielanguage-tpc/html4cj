// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testDocumentType_01_01(): Unit {
        let sc = DocumentType.SYSTEM_KEY
        @Assert(6,sc.size)
        let sc1 = DocumentType.PUBLIC_KEY
        @Assert(6,sc1.size)
    }

    @TestCase
    func testDocumentType_01_02(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        sc.setPubSysKey("")
        @Assert(37,sc.toString().size)
    }

    @TestCase
    func testDocumentType_01_03(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        sc.setPubSysKey("*--------------")
        @Assert(53,sc.toString().size)
    }

    @TestCase
    func testDocumentType_01_04(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        sc.setPubSysKey("你好仓颉！【】")
        @Assert(45,sc.toString().size)
    }

    @TestCase
    func testDocumentType_01_05(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        sc.setPubSysKey("Hello Cangjie Lang\n")
        @Assert(57,sc.toString().size)
    }
}
