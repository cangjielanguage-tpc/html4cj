// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public func asList(): ArrayList<Attribute>
 */

@Test
public class AttributesTest {
  let ins_1:Attributes = Attributes()
  let sourceDataIns:SourceData = SourceData()
  var strRes:String =""
  var returnFlag:Int64 =  0
  var resInt:Int64 =  -1
  var resArrL:ArrayList<Attribute> =  ArrayList<Attribute>()
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()

  @TestCase
  func testAttributes_asList_01():Unit{ 
    // public func asList(): ArrayList<Attribute>
    try{
      resArrL = ins_1.asList() // 空
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(resArrL.size, 0)
    // public func add(key: String, value: ?String): Attributes
    strRes = ins_1.add("keY_1",Some(tuple_res[0][9])).toString()
    @Assert(strRes.size, 135) 
    strRes = ins_1.getIgnoreCase("key_1")
    @Assert(strRes.size, 122)
    resArrL = ins_1.asList()
    @Assert(resArrL.size, 1)

    @Assert(returnFlag, 0)
  }

  @TestCase
  func testAttributes_asList_02():Unit{ 
    let ins_2:Attributes = Attributes()
    var strRes:String =""
    for(i in 0..5){
      strRes = ins_2.put("key_${i}",Some("value_${i}")).toString()
    }
    resInt = ins_2.size
    @Assert(resInt, 5)
    resArrL = ins_2.asList()
    @Assert(resArrL.size, 5)
    @Assert(resArrL[1].toString(),"key_1=\"value_1\"" ) // key_1="value_1"

    ins_2.remove("key_3")
    resArrL = ins_2.asList()
    @Assert(resArrL.size, 4)

  }

  @TestCase
  func testAttributes_asList_03():Unit{ 
    let ins_3:Attributes = Attributes()
    var strRes:String =""
    ins_3.put("/key",Some("/2value_")).toString()
    for(i in 0..5){
      strRes = ins_3.put("key_${i}",Some("value_${i}")).toString()
    }
    ins_3.put("data-animal-type",Some("value_data"))
    resInt = ins_3.size
    @Assert(resInt, 7)
    resArrL = ins_3.asList() // 不包含\开头的属性
    @Assert(resArrL.size, 6)

  }

}