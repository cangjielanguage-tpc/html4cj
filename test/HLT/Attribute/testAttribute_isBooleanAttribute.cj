// 3rd_party_lib:soup4cj/build/soup4cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(key: String, value: ?String)
  public static func isBooleanAttribute(key: String): Bool
 */

@Test
public class AttributeTest {
  let ins_1:Attribute = Attribute("Attribute_K1","中文值【哈喽！】")
  var boolRes:Bool = false
  var returnFlag:Int64 =  -1

  @TestCase
  func testAttribute_isBooleanAttribute_01():Unit{ 
    // public static func isBooleanAttribute(key: String): Bool
    boolRes = Attribute.isBooleanAttribute("isBooleanAttribute_false") // false
    println("boolRes: ${boolRes}")
    @Assert(boolRes, false) 

    boolRes = Attribute.isBooleanAttribute("allowfullscreen") // 此属性名称在HTML5中定义为布尔属性
    println("boolRes: ${boolRes}")
    @Assert(boolRes, true) 

  }

  @TestCase
  func testAttribute_html_02():Unit{ 
    var strArr:Array<String> = Array<String>(["allowfullscreen","async","autofocus","checked","compact","declare",
    "default","defer","disabled","formnovalidate","hidden","inert","ismap","itemscope","multiple","muted","nohref",
    "noresize","noshade","novalidate","nowrap","open","readonly","required","reversed","seamless","selected","sortable","truespeed","typemustmatch"])

    var count:Int64 = 0
    var intArr:Array<Int64> = Array<Int64>(strArr.size,item:-1)
    for(i in 0..strArr.size){
      boolRes = Attribute.isBooleanAttribute(strArr[i]) 
      if(!boolRes){
        intArr[i] = i
        continue
      }
      count += intArr[i]
    }
    println("count: ${count}")
    // [-1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1]
    @Assert(count, -30)

    var count2:Int64 = 0
    for(j in 0..strArr.size){
      if(j % 2 == 0){
        strArr[j] = "Attribute_${j}"
      }
      boolRes = Attribute.isBooleanAttribute(strArr[j]) 
      if(!boolRes){
        intArr[j] = j
        count2 += intArr[j]
        continue
      }
    }
    // intArr : [0, -1, 2, -1, 4, -1, 6, -1, 8, -1, 10, -1, 12, -1, 14, -1, 16, -1, 18, -1, 20, -1, 22, -1, 24, -1, 26, -1, 28, -1]
    println("count2: ${count2}")
    @Assert(count2, 210)

  }

}