// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*


@Test
public class TagTest {
  let settings_1:ParseSettings = ParseSettings.htmlDefault // ParseSettings(false, false)
  let settings_2:ParseSettings = ParseSettings(true, false) 
  let settings_3:ParseSettings = ParseSettings(true, true) 
  let sourceDataIns:SourceData = SourceData()
  var intRes:Int64 = -1
  var boolRes:Bool = false
  var strRes:String = ""
  var str1:String = """
                      Cangjie\n 你好
                    """
  var str2:String = ##"
                      Cangjie\f 你好
                    "##
  var returnFlag:Int64 =  -1


  @TestCase
  func testTag_valueOf_01():Unit{
    var tagIns1:Tag = Tag.valueOf(" Bo dy ",settings_1)
    var tagIns2:Tag = Tag.valueOf("中文_|<t ag>",settings_1)
    var tagIns3:Tag = Tag.valueOf(str1,settings_2)
    var tagIns4:Tag = Tag.valueOf(str2,settings_3)
    // public static func valueOf(tagName: String, settings: ParseSettings): Tag
    strRes = tagIns1.toString()
    @Assert(strRes, "bo dy") 
    strRes = tagIns2.toString()
    @Assert(strRes, "中文_|<t ag>") 
    strRes = tagIns3.toString()
    @Assert(sourceDataIns.parseString(strRes),"Cangjie你好") 
    strRes = tagIns4.toString()
    @Assert(sourceDataIns.parseString(strRes),"Cangjie\\f你好")
    
    // public func getName(): String
    strRes = tagIns1.getName()
    @Assert(strRes, "bo dy")
    strRes = tagIns2.getName()
    @Assert(strRes, "中文_|<t ag>")
    // public func normalName(): String
    strRes = tagIns3.normalName()
    @Assert(sourceDataIns.parseString(strRes),"cangjie你好") 
    strRes = tagIns4.normalName()
    // println("strRes_1:>> ${strRes}")
    @Assert(sourceDataIns.parseString(strRes),"cangjie\\f你好")

  }

  @TestCase
  func testTag_valueOf_02():Unit{ 
    var tagIns1:Tag = Tag.valueOf(" Bo dy ")
    var tagIns2:Tag = Tag.valueOf("中文_|<t ag>")
    var tagIns3:Tag = Tag.valueOf(str1)
    var tagIns4:Tag = Tag.valueOf(str2)

    @Assert(tagIns1.getName(), "Bo dy") 
    @Assert(tagIns1.normalName(), "bo dy") 
    @Assert(tagIns2.toString(), "中文_|<t ag>") 
    @Assert(tagIns2.getName(), "中文_|<t ag>") 
    @Assert(tagIns2.getName(), "中文_|<t ag>") 
    @Assert(sourceDataIns.parseString(tagIns4.getName()), "Cangjie\\f你好") 
    @Assert(sourceDataIns.parseString(tagIns3.toString()), "Cangjie你好") 

  }

  @TestCase
  func testTag_valueOf_03():Unit{ 
    try{
      Tag.valueOf(" ")
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      @Assert(e1.toString().contains("Exception: String must not be empty"), true)
      returnFlag = 0
    }

  }

}
