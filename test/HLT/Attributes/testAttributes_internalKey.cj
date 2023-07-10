// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func internalKey(key: String): String

 */

@Test
public class AttributesTest {
  let ins_1:Attributes = Attributes()
  var strRes:String =""
  var returnFlag:Int64 =  -1
  var resInt:Int64 =  -1

  @TestCase
  func testAttributes_internalKey_01():Unit{ 
    returnFlag = 0
    // public static func internalKey(key: String): String
    try{
      strRes = Attributes.internalKey("key不存在") //key不存在，业务不会有显式异常
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes, "/key不存在")
    @Assert(returnFlag, 0)
  }

  @TestCase
  func testAttributes_internalKey_02():Unit{ 
    let ins_2:Attributes = Attributes()
    var strRes:String =""
    for(i in 0..5){
      strRes = ins_2.put("key_${i}",Some("value_${i}")).toString()
    }
    resInt = ins_2.size
    @Assert(resInt, 5)
    // #############################################
    strRes = Attributes.internalKey("key_3")
    @Assert(strRes, "/key_3")
    strRes = Attributes.internalKey("")
    @Assert(strRes, "/")
  }

}