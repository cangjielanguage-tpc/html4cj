// 3rd_party_lib:soup4cj/build/soup4cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(key: String, value: ?String)
  public func html(): String
 */

@Test
public class AttributeTest {
  let ins_1:Attribute = Attribute("Attribute_K1","中文值【哈喽！】")
  var strRes:String =""
  var returnFlag:Int64 =  -1

  @TestCase
  func testAttribute_html_01():Unit{ 
    // public func getValue(): String
    strRes = ins_1.getValue()
    @Assert(strRes, "中文值【哈喽！】") 

    // public func html(): String
    strRes = ins_1.html()
    println("strRes_2: ${strRes}")
    @Assert(strRes, "Attribute_K1=\"中文值【哈喽！】\"") 

  }

  @TestCase
  func testAttribute_html_02():Unit{ 
    // public func hasDeclaredValue(): Bool
    var resBool:Bool = ins_1.hasDeclaredValue()
    println("resBool: ${resBool}")
    @Assert(resBool, true)

    ins_1.setValue(Option<String>.None)
    resBool = ins_1.hasDeclaredValue()
    println("resBool: ${resBool}")
    @Assert(resBool, false)

    strRes = ins_1.html()  // Attribute_K1
    println("strRes_2_2: ${strRes}")
    @Assert(strRes, "Attribute_K1")


  }

}