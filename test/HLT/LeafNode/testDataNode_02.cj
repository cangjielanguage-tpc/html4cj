// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

@Test
public class ParserTest {
    @TestCase
    func testDataNode_02_01(): Unit {
        let datas = DataNode("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang")
        let src = datas.setWholeData("*-*#$^--------")
        @Assert(14,src.toString().size)
    }

    @TestCase
    func testDataNode_02_02(): Unit {
        let datas = DataNode("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang")
        let src = datas.setWholeData("")
        @Assert(0,src.toString().size)
    }

    @TestCase
    func testDataNode_02_03(): Unit {
        let datas = DataNode("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang")
        let src = datas.setWholeData("Hello Cangjie Lang\n")
        @Assert(19,src.toString().size)
    }

    @TestCase
    func testDataNode_02_04(): Unit {
        let datas = DataNode("#dataHello Cang!@#$%^&*()_+:<>?|jie Lang")
        let src = datas.setWholeData("你好仓颉！【】")
        @Assert(7,src.toString().size)
    }
}
