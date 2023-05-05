// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func padding(width: Int64): String
 */

@Test
public class StringUtilTest {
  let sourceDataIns:SourceData = SourceData()
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
  var res_arr:Array<String> = sourceDataIns.getStrData(12,"arr")[0]
  var strRes:String =""
  var returnFlag:Int64 =  0

  @TestCase
  func testStringUtil_padding_01():Unit{ 
    // public static func padding(width: Int64): String
    strRes = StringUtil.padding(0)
    @Assert(strRes,"") 

    strRes = StringUtil.padding(2)
    @Assert(strRes.size,2) 

    strRes = StringUtil.padding(29)
    @Assert(strRes.size,29) 

    var str = "仓颉"
    strRes = str+StringUtil.padding(30)
    println("strRes: ${strRes}")
    @Assert(strRes.size,32) 

    try{
      strRes = str+StringUtil.padding(32) //填充的最大字符数默认限制为30，超出部分忽略
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes.size,32) 

    @Assert(returnFlag, 0)
  }

  @TestCase
  func testStringUtil_padding_02():Unit{ 
    returnFlag = -1
    try{
      strRes = StringUtil.padding(-2) // strings为空
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      @Assert(e1.toString().contains("Exception: width must be >= 0"), true) 
      returnFlag = 0
    }

    var str = "^&$%$#()<>" 
    strRes = StringUtil.padding(2)+str+StringUtil.padding(10)+"end!"  //   ^&$%$#()<>          end!
    println("strRes22: ${strRes}")
    println("strRes22: ${strRes.size}")

    @Assert(strRes, "  ^&$%$#()<>          end!")
    @Assert(strRes.size, 26)

    @Assert(returnFlag, 0)
  }

}