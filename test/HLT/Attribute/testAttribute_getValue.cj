// 3rd_party_lib:html4cj/build/html4cj
// 3rd_party_lib_ohos:html4cj/build/aarch64-linux-ohos/html4cj
//dependence:../util_test/createsourcedata.cj

from html4cj import html4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(key: String, value: ?String)
  public func setKey(key: String): Unit
  public func getKey(): String
 */

@Test
public class AttributeTest {
  let ins_1:Attribute = Attribute("Attribute_K1","中文值【哈喽！】")
  let sourceDataIns:SourceData = SourceData()
  var strRes:String =""
  var returnFlag:Int64 =  -1

  @TestCase
  func testAttribute_getValue_01():Unit{ 
    // public func getValue(): String
    strRes = ins_1.getValue()
    @Assert(strRes, "中文值【哈喽！】") 

    // public func setValue(val: ?String): String
    ins_1.setValue(Option<String>.Some("setKey: 新键_K1"))
    strRes = ins_1.getValue()
    @Assert(strRes, "setKey: 新键_K1") 

  }

  @TestCase
  func testAttribute_getValue_02():Unit{ 
    returnFlag = 0
    // public func getValue(): String
    strRes = ins_1.getValue()
    @Assert(strRes, "setKey: 新键_K1")

    ins_1.setValue(Option<String>.None)
    // public func setValue(val: ?String): String
    try{
      strRes = ins_1.getValue()
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }

    @Assert(returnFlag, 0) 

  }

  @TestCase
  func testAttribute_getValue_03():Unit{ 
    returnFlag = 0
    let ins_3:Attribute = Attribute("hello","")
    // public func getValue(): String
    try{
      strRes = ins_3.getValue()
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes, "")
    ins_3.setValue(Option<String>.Some("Hello Cang!@#$%^&*()_+:<>?|jie Lang你好！"))
    strRes = ins_3.getValue()
    @Assert(strRes, "Hello Cang!@#$%^&*()_+:<>?|jie Lang你好！")

    @Assert(returnFlag, 0) 

  }

  @TestCase
  func testAttribute_getValue_04():Unit{ 
    let str:String = sourceDataIns.getLargeString(20000) //超长
    returnFlag = 0
    let ins_4:Attribute = Attribute("hello",str)
    // public func getValue(): String
    try{
      strRes = ins_4.getValue()
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    ins_4.setValue(Option<String>.Some("Hello Cang!@#$%^&*()_+:<>?|jie Lang你好！"))
    strRes = ins_4.getValue()
    @Assert(strRes, "Hello Cang!@#$%^&*()_+:<>?|jie Lang你好！")

    @Assert(returnFlag, 0) 

  }

}