// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testDocumentType_03_01(): Unit {
        let sc = DocumentType("*-----------", "Hello Cang!@#$%^&*()_+:<>?|jie Lang", "你好仓颉！【】")
        let src = sc.name()
        @Assert(12,src.toString().size)
    }

    @TestCase
    func testDocumentType_03_02(): Unit {
        let sc = DocumentType("*-----------", "Hello Cang!@#$%^&*()_+:<>?|jie Lang", "你好仓颉！【】")
        let src = sc.publicId()
        @Assert(35,src.toString().size)
    }

    @TestCase
    func testDocumentType_03_03(): Unit {
        let sc = DocumentType("*-----------", "Hello Cang!@#$%^&*()_+:<>?|jie Lang", "你好仓颉！【】")
        let src = sc.systemId()
        @Assert(7,src.toString().size)
    }

    @TestCase
    func testDocumentType_03_04(): Unit {
        let sc = DocumentType("*-----------", "Hello Cang!@#$%^&*()_+:<>?|jie Lang", "你好仓颉！【】")
        let src = sc.nodeName()
        @Assert(8,src.toString().size)
    }
}
