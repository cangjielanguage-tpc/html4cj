// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*


@Test
public class SrcRangeTest {
  // public SrcPosition(pos: Int64, lineNumber: Int64, columnNumber: Int64)
  let srcPositionIns_1:SrcPosition = SrcPosition(0,0,0)
  let sourceDataIns:SourceData = SourceData()
  var intRes:Int64 = -1
  var boolRes:Bool = false
  var strRes:String = ""
  var returnFlag:Int64 =  -1

  @TestCase
  func testSrcPosition_compare_01():Unit{ 
    intRes = srcPositionIns_1.pos() // public func pos(): Int64
    @Assert(intRes, 0) 
    intRes = srcPositionIns_1.lineNumber() // public func lineNumber(): Int64
    @Assert(intRes, 0) 
    intRes = srcPositionIns_1.columnNumber() // public func columnNumber(): Int64
    @Assert(intRes, 0) 
    strRes = srcPositionIns_1.toString()
    @Assert(strRes, "0,0:0") 
    // public override func hashCode(): Int64
    intRes = srcPositionIns_1.hashCode()
    @Assert(intRes, 0) 
    let srcPositionIns_2:SrcPosition = SrcPosition(-1,-1,-1)
    // let srcPositionIns_3:SrcPosition = SrcPosition(1,2,3)
    boolRes = srcPositionIns_2 == srcPositionIns_1
    @Assert(boolRes, false)
    let srcPositionIns_4:SrcPosition = SrcPosition(-1,-1,-1)
    @Assert(srcPositionIns_4 == srcPositionIns_2, true)
    @Assert(srcPositionIns_4.hashCode() == srcPositionIns_2.hashCode(), true)
    @Assert(srcPositionIns_4.toString(), "-1,-1:-1")
    @Assert(srcPositionIns_4.toString() == srcPositionIns_2.toString(), true)

  }

}