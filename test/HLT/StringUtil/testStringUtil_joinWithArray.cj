// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func join(strings: Array<String>, sep: String): String
 */

@Test
public class StringUtilTest {
  let sourceDataIns:SourceData = SourceData()
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
  var res_arr:Array<String> = sourceDataIns.getStrData(12,"arr")[0]
  var strRes:String =""
  var returnFlag:Int64 =  0

  @TestCase
  func testStringUtil_joinWithArray_01():Unit{ 
    // public static func join(strings: Array<String>, sep: String): String
    strRes = StringUtil.join(res_arr,"【。。】")
    @Assert(strRes.contains("str__arr_0【。。】str__arr_1【。。】str__arr_2【。。】str__arr_3"), true) 
    @Assert(strRes.size, 166)

    strRes = StringUtil.join(res_arr,"/&=分隔符")
    @Assert(strRes.contains("str__arr_0/&=分隔符str__arr_1/&=分隔符str__arr_2/&=分隔符str__arr_3/&=分隔符"), true) 
    @Assert(strRes.size, 188)

    strRes = StringUtil.join(res_arr,"=0_0=")
    @Assert(strRes.contains("str__arr_0=0_0=str__arr_1=0_0=str__arr_2=0_0=str__arr_3=0_0=str__arr_4=0_0="), true) 
    @Assert(strRes.size, 177)

  }

  @TestCase
  func testStringUtil_joinWithArray_02():Unit{ 
    try{
      strRes = StringUtil.join(Array<String>(),">>") // strings为空
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes, "")

    try{
      strRes = StringUtil.join(res_arr,"")
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 2
    }
    // println("strRes22: ${strRes}")
    @Assert(strRes.contains("str__arr_0str__arr_1str__arr_2str__arr_3str__arr_4str__arr_5str"), true) 
    @Assert(strRes.size, 122)

    @Assert(returnFlag, 0)
  }


  @TestCase
  func testStringUtil_joinWithArray_03():Unit{ 
    returnFlag = 0
    strRes = StringUtil.join(res_arr,tuple_res[0][4])
    // println("strRes22: ${strRes}")
    @Assert(strRes.size, 826)
    try{
      strRes = StringUtil.join(sourceDataIns.getStrData(50000,"arr")[0],"##") // strings超长
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    // println("strRes: ${strRes.size}")
    @Assert(strRes.contains("str__arr_0##str__arr_1##str__arr_2##str__arr_3##str__arr_4##str__arr_5##"), true) 
    @Assert(strRes.size, 788888)

    @Assert(returnFlag, 0)
  }

}