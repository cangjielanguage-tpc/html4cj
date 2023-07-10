// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(tag: String)
  public init(tag: Tag, baseUri: ?String, attributesValue: ?Attributes)
  public init(tag: Tag, baseUri: ?String)
  public func appendTo(parent: Element): Element
 */

@Test
public class ElementTest {
  var strRes:String =""
  var intRes:Int64 = -1
  let sourceDataIns:SourceData = SourceData()
  var returnFlag:Int64 =  0

  let root_1:Element = Element(Tag.valueOf("Title"),"https://www.baidu.com/",None)
  let ele_super1:Element = Element(Tag.valueOf("ele_super1"),"https://www.baidu.com/",None)
  let ele_sub1:Element = Element(Tag.valueOf("ele_sub1"),"",None)
  var attrs_2:Attributes = Attributes()
  let ele_sub2:Element = Element(Tag.valueOf("ele_sub2"),"https://www.baidu.com/",attrs_2)
  let ele_sub3:Element = Element(Tag.valueOf("T ag_$1"),None)

  @TestCase
  func testElement_appendTo_01():Unit{ 
    let ele_Root1:Element = Element("ROOT_1")
    @Assert(ele_Root1.attributes().toString(),"")
    @Assert(ele_Root1.childNodeSize(),0)
    var ele_res:Element = Element("res")
    // public func appendTo(parent: Element): Element
    try{
      ele_res = ele_Root1.appendTo(ele_Root1) // 
    }catch(e1:Exception){
      println("e11:>> ${e1}")
      returnFlag = 1
    }
    @Assert(ele_Root1.childNodeSize(),1)
    @Assert(ele_Root1.child(0).normalName(),"root_1")

    root_1.appendChild(ele_sub1)
    ele_res = ele_sub2.appendTo(root_1) 
    @Assert(ele_res.normalName(),"ele_sub2")
    @Assert(ele_res.childNodeSize(),0)

    ele_sub2.appendChild(ele_sub1)
    @Assert(ele_sub2.childNodeSize(),1)
    ele_res = ele_sub2.appendTo(ele_sub1) 
    @Assert(ele_res.normalName(),"ele_sub2")
    @Assert(ele_res.childNodeSize(),1)

    @Assert(returnFlag,0)
  }

}
