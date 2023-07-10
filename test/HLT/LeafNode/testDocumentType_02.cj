// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testDocumentType_02_01(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        let src = sc.name()
        @Assert(4,src.toString().size)
    }

    @TestCase
    func testDocumentType_02_02(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        let src = sc.publicId()
        @Assert(19,src.toString().size)
    }

    @TestCase
    func testDocumentType_02_03(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        let src = sc.systemId()
        @Assert(0,src.toString().size)
    }

    @TestCase
    func testDocumentType_02_04(): Unit {
        let sc = DocumentType("html", "-//IETF//DTD HTML//", "")
        let src = sc.nodeName()
        @Assert(8,src.toString().size)
    }
}
