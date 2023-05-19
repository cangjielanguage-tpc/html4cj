// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public func put(key: String, value: ?String): Attributes
  public func clone(): Attributes
  public override func hashCode(): Int64
  public operator func !=(that: Attributes): Bool
  public operator func ==(that: Attributes): Bool
 */

@Test
public class AttributesTest {
  let ins_1:Attributes = Attributes()
  let sourceDataIns:SourceData = SourceData()
  var strRes:String =""
  var returnFlag:Int64 =  0
  var resInt:Int64 =  -1
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()

  @TestCase
  func testAttributes_compare01():Unit{ 
    // public override func hashCode(): Int64
    var hashCode_1 = ins_1.hashCode()
    println("res_1: ${hashCode_1}")
    var attr_1 = ins_1.clone()
    var hashCode_2 = attr_1.hashCode()
    println("res_2: ${hashCode_2}")
    @Assert(hashCode_1 != hashCode_2, true) 
    @Assert(ins_1 == attr_1 ,true ) 

    attr_1.put(tuple_res[0][1],Some(tuple_res[0][9])) //修改属性值后再次判等
    var hashCode_3 = attr_1.hashCode()
    @Assert(hashCode_3 != hashCode_2,true ) 
    @Assert(ins_1 != attr_1,true ) 
    @Assert(hashCode_1 ,ins_1.hashCode())

    let ins_2:Attributes = Attributes()
    var strRes:String =""
    ins_2.add("/key",Some("/value_"))
    for(i in 0..350){
      ins_2.put("key_${i}",Some("value_${i}"))
    }
    var hashCode_4 = ins_2.hashCode()
    println("res_4: ${hashCode_4}")
    @Assert(hashCode_4 , 5153767170296467463) 

    @Assert(returnFlag, 0)
  }


}