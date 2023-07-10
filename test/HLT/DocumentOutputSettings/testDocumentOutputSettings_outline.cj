// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init()
  public func outline(): Bool
  public func outline(outlineMode: Bool): DocumentOutputSettings
 */

@Test
public class DocumentOutputSettingsTest {
  let ins_1:DocumentOutputSettings = DocumentOutputSettings()
  let sourceDataIns:SourceData = SourceData()
  var boolRes:Bool = false
  var returnFlag:Int64 =  -1

  @TestCase
  func testDocumentOutputSettings_outline_01():Unit{ 
    // 未经设置，得到为false
    // public func outline(): Bool
    boolRes = ins_1.outline()
    @Assert(boolRes, false) 

    var ins_2:DocumentOutputSettings = ins_1.clone()
    // public func outline(outlineMode: Bool): DocumentOutputSettings
    ins_2 = ins_1.outline(12 > 3 ) // true
    @Assert(ins_2.outline(),true) 

    ins_2 = ins_1.outline(false) 
    @Assert(ins_2.outline() == false, true) 

    var QuirksMode_1: QuirksMode = QuirksMode.quirks
    var QuirksMode_2: QuirksMode = QuirksMode.limitedQuirks
    var QuirksMode_3: QuirksMode = QuirksMode.quirks
    @Assert(QuirksMode_1 == QuirksMode_3, true) 
    @Assert(QuirksMode_1 != QuirksMode_2, true) 
    @Assert(QuirksMode_1.toString(),"quirks" ) 

  }

}