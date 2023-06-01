// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public init(tag: String)
  public init(tag: Tag, baseUri: ?String, attributesValue: ?Attributes)
  public init(tag: Tag, baseUri: ?String)
  public func appendChildren(children: Collection<Node>): Element
 */

@Test
public class ElementTest {
  let ins_1:Attribute = Attribute("Attribute_K1","中文值【哈喽！】")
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

  let eleArr:Array<Node> = Array<Node>([root_1,ele_super1,ele_sub1])
  // let eleArr:Array<Node> = Array<Node>([root_1,ele_super1,ele_sub3])
  let eleArrL:ArrayList<Node> = ArrayList<Node>([root_1,ele_sub1,ele_sub2,ele_sub3])
  let eleSet:HashSet<Node> = HashSet<Node>([root_1,ele_super1,ele_sub1,ele_sub2,ele_sub3])
        
  @TestCase
  func testElement_appendChildren_01():Unit{ 
    let ele_Root1:Element = Element("ROOT_1")
    @Assert(ele_Root1.attributes().toString(),"")
    @Assert(ele_Root1.childNodeSize(),0)
    var ele_res:Element = Element("res")
    // public func appendChildren(children: Collection<Node>): Element
    try{
      ele_res = ele_Root1.appendChildren(Array<Node>()) // children 为空 无异常，同java
    }catch(e1:Exception){
      println("e11:>> ${e1}")
      returnFlag = 1
    }
    @Assert(ele_Root1.childNodeSize(),0)

    var eleArrL_2:ArrayList<Node> = ArrayList<Node>()
    for(i in 0..81){
      eleArrL_2.append(Element(Tag.valueOf("Tag_${i+1}"),"https://www.baidu.com/",None))
    }
    ele_res = ele_Root1.appendChildren(eleArrL_2)
    @Assert(ele_Root1.childNodeSize(),81)
    @Assert(eleArrL_2[eleArrL_2.size -2].normalName(), "tag_${eleArrL_2.size -1}")

    @Assert(returnFlag,0)
  }

   @TestCase
  func testElement_appendChildren_02():Unit{ 
    let ele_super1:Element = Element(Tag.valueOf("ele_super1"),"https://www.baidu.com/",None)
    let ele_sub1:Element = Element(Tag.valueOf("ele_sub1"),"",None)
    var attrs_2:Attributes = Attributes()
    let ele_sub2:Element = Element(Tag.valueOf("ele_sub2"),"https://www.baidu.com/",attrs_2)
    let ele_sub3:Element = Element(Tag.valueOf("T ag_$1"),None)

    let eleArr:Array<Node> = Array<Node>([root_1,ele_super1,ele_sub1])
    let eleArr2:Array<Node> = Array<Node>([ele_sub3,ele_sub3,ele_sub3])
    let eleArrL:ArrayList<Node> = ArrayList<Node>([root_1,ele_sub1,ele_sub2,ele_sub3])
    let eleSet:HashSet<Node> = HashSet<Node>([root_1,ele_super1,ele_sub1,ele_sub2,ele_sub3])

    let ele_Root1:Element = Element("ROOT_1")
    @Assert(ele_Root1.attributes().toString(),"")
    @Assert(ele_Root1.childNodeSize(),0)
    var ele_res:Element = Element("res")
    ele_Root1.appendChildren(eleArr)
    @Assert(ele_Root1.childNodeSize(),3)
    ele_super1.appendChild(ele_sub1)
    @Assert(ele_super1.childNodeSize(),1)
    @Assert(ele_super1.child(0) == ele_sub1 ,true )
    ele_super1.appendChild(ele_sub1)
    @Assert(ele_super1.childNodeSize(),1)

    try{
      ele_super1.appendChildren(eleArr)   // 异常，同java
    }catch(e1:Exception){
      // println("e21:>> ${e1}")
      @Assert(e1.toString().contains("IndexOutOfBoundsException: index: 1, size: 0"), true)

    }

    try{
      ele_sub1.appendChildren(eleArr2)   //批量添加相同节点 异常，同java
    }catch(e1:Exception){
      // println("e22:>> ${e1}")
      @Assert(e1.toString().contains("IndexOutOfBoundsException: index: 0, size: 0"), true)
      returnFlag = 0
    }
    ele_sub1.appendChild(ele_sub2) //当前为子节点
    @Assert(ele_sub1.childNodeSize(),1)

    try{
      ele_sub1.appendChildren(ArrayList<Node>()) // children 为空 无异常，同java
    }catch(e1:Exception){
      println("e31:>> ${e1}")
      returnFlag = 1
    }

    try{
      ele_sub3.appendChildren(HashSet<Node>()) // children 为空 无异常，同java
    }catch(e1:Exception){
      println("e32:>> ${e1}")
      returnFlag = 2
    }

    @Assert(returnFlag,0)

  } 

}
