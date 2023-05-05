// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func isBlank(string: String): Bool
 */

@Test
public class StringUtilTest {
  let sourceDataIns:SourceData = SourceData()
  var strRes:String =""
  var resBool:Bool = false
  var returnFlag:Int64 =  0
  var base_arr:Array<String> = Array<String>([String(Array<Char>(12,item:'\t')),String(Array<Char>(21,item:'\n')),
                              String(Array<Char>(32,item:'\f')),String(Array<Char>(16,item:'\r'))])

  @TestCase
  func testStringUtil_isBlank_01():Unit{ 
    // public static func isBlank(string: String): Bool  测试字符串是否全是空格、\t、\n、\f、\r，或空字符串
    resBool = StringUtil.isBlank("") //空str
    @Assert(resBool,true) 

    var str1: String = """
                    """
    var str2: String = #""#
    
    resBool = StringUtil.isBlank(str1) //空str
    @Assert(resBool,true) 

    resBool = StringUtil.isBlank(str2) //空str
    @Assert(resBool,true) 

    resBool = StringUtil.isBlank("      ") //全空格
    @Assert(resBool,true) 

    resBool = StringUtil.isBlank("   \\t \\g   ") 
    @Assert(resBool,false) 

    resBool = StringUtil.isBlank(" 沧海难为水") 
    @Assert(resBool,false) 

  }

  @TestCase
  func testStringUtil_isBlank_02():Unit{ 
    returnFlag = -1
    for(i in 0..base_arr.size){
      resBool = StringUtil.isBlank(base_arr[i]) 
      if(!resBool){
        strRes += base_arr[i]
      }
    }
    // println("strRes:>> ${strRes}")
    @Assert(strRes, "")
    var str1 = base_arr[0]+base_arr[1]+base_arr[2]+base_arr[3]
    println("str1:>> ${str1.size}")
    @Assert(str1.size,81) 

    resBool = StringUtil.isBlank(str1) 
    @Assert(resBool,true) 

    resBool = StringUtil.isBlank(str1+"%end%") 
    @Assert(resBool,false) 

  }

}