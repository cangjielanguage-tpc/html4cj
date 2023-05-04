// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(key: String, value: ?String)
  public func setKey(key: String): Unit
  public func getKey(): String
 */

@Test
public class AttributeTest {
  let ins_1:Attribute = Attribute("Attribute_K1","Attribute_V1")
  let sourceDataIns:SourceData = SourceData()
  var strRes:String =""
  var returnFlag:Int64 =  -1

  @TestCase
  func testAttribute_getKey_01():Unit{ 
    // public func getKey(): String
    strRes = ins_1.getKey()
    @Assert(strRes, "Attribute_K1") 
    // public func setKey(key: String): Unit
    ins_1.setKey("setKey: 新键_K1")
    strRes = ins_1.getKey()
    @Assert(strRes, "setKey: 新键_K1") 

    strRes = ins_1.getValue()
    @Assert(strRes, "Attribute_V1") 

  }

  @TestCase
  func testAttribute_getKey_02():Unit{ 
    let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
    let ins_2:Attribute = Attribute(tuple_res[0][1],tuple_res[0][9])
    strRes = ins_2.getKey()
    println("strRes: ${strRes}")
    @Assert(strRes, "\"Hello Cangjie Lang\"") 
    ins_2.setKey(tuple_res[1][3]) //插值str
    strRes = ins_2.getKey()
    println("strRes_2: ${strRes.size}")
    // @Assert(strRes, "插值==>你好仓颉！【】::\nHello,\nCangjie\nLang") 
    @Assert(strRes.size, 82) 

    strRes = ins_2.getValue()
    // strRes_3: Hello Cang!@#$%^&*()_+:<>?|jie LangHello Cangjie Lang\nHello,\nCangjie Lang\n你好\n
    println("strRes_3: ${strRes.size}")
    @Assert(strRes.size, 122) 

  }

  @TestCase
  func testAttribute_getKey_03():Unit{ 
    let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
    try{
       let ins_3:Attribute = Attribute("",tuple_res[0][9])
       strRes = ins_3.getKey()
       try{
          strRes = ins_3.getValue()
        }catch(e1:Exception){
          println("e1:>> ${e1}")
          returnFlag = 1
        }
    }catch(e2:Exception){
      println("e2:>> ${e2}")
      @Assert(e2.toString().contains("Object must not be null"), true) 
      returnFlag = 0
    }
    // strRes_3: Hello Cang!@#$%^&*()_+:<>?|jie LangHello Cangjie Lang\nHello,\nCangjie Lang\n你好\n
    println("strRes_3: ${strRes.size}")
    @Assert(strRes.size, 122) 

  }

  @TestCase
  func testAttribute_getKey_04():Unit{ 
    let str:String = sourceDataIns.getLargeString(5000) //超长
    let ins_3:Attribute = Attribute(str,"key_键一")
    strRes = ins_3.getKey()
    println("strRes_3: ${strRes.size}")
    // @Assert(strRes.size, 111934) 
  }

}