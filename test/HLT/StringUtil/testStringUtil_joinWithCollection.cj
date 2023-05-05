// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func join(strings: Collection<String>, sep: String): String
 */

@Test
public class StringUtilTest {
  let sourceDataIns:SourceData = SourceData()
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
  let sourceDataIns_2:SourceData = SourceData(tuple_res[0][8]) // "\"Hello Cangjie Lang\"你好仓颉！【】"
  var res_arr:Array<String> = sourceDataIns.getStrData(12,"arr")[0]
  var res_arrL:ArrayList<String> = sourceDataIns.getStrData(21,"arrL")[1]
  var res_set:HashSet<String> = sourceDataIns.getStrData(32,"set")[2]
  var strRes:String =""
  var returnFlag:Int64 =  0

  @TestCase
  func testStringUtil_joinWithCollection_01():Unit{ 
    strRes = StringUtil.join(res_arrL,">>")
    @Assert(strRes.contains("str__arrL_0>>str__arrL_1>>str__arrL_2>>str__arrL_3>>str__arrL_4>>str__arrL_5>>"), true) 
    @Assert(strRes.size, 282)

    strRes = StringUtil.join(res_arrL,"/&=分隔符")
    @Assert(strRes.contains("str__arrL_0/&=分隔符str__arrL_1/&=分隔符str__arrL_2/&=分隔符str__arrL_3/&=分隔符str__arrL_4/&=分隔符"), true) 
    @Assert(strRes.size, 362)

    strRes = StringUtil.join(res_set,"=0_0=")
    @Assert(strRes.contains("str__set_0=0_0=str__set_1=0_0=str__set_2=0_0=str__set_3=0_0=str__set_4=0_0="), true) 
    @Assert(strRes.size, 497)

  }

  @TestCase
  func testStringUtil_joinWithCollection_02():Unit{ 
    try{
      strRes = StringUtil.join(ArrayList<String>(),">>")
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes, "")

    try{
      strRes = StringUtil.join(HashSet<String>(),"（）")
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 2
    }
    @Assert(strRes, "")
    strRes = StringUtil.join(res_set,"")
    @Assert(strRes.contains("str__set_0str__set_1str__set_2str__set_3str__set_4str__set_5str__set_6"), true) 
    @Assert(strRes.size, 342)

    @Assert(returnFlag, 0)
  }

  @TestCase
  func testStringUtil_joinWithCollection_03():Unit{ 
    println("sourceDataIns_2.size:>>${sourceDataIns_2.size}")
    try{
      strRes = StringUtil.join(sourceDataIns_2,">>") // sourceDataIns_2 ：SourceData <:Collection<String>
    }catch(e1:Exception){
      // println("e1:>> ${e1}")
      e1.printStackTrace()
      returnFlag = 1
    }
    // println("strRes: ${strRes.size}")
    @Assert(strRes.contains("start with \"_0>>start with H_1>>start with e_2>>start with l_3>>start with l_4>>start with"), true) 
    @Assert(strRes.size, 447)

    @Assert(returnFlag, 0)
  }

  @TestCase
  func testStringUtil_joinWithCollection_04():Unit{ 
    returnFlag = 0
    try{
      strRes = StringUtil.join(sourceDataIns.getStrData(50000,"arrL")[1],"##") // strings超长
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    // println("strRes: ${strRes.size}")
    @Assert(strRes.contains("str__arrL_0##str__arrL_1##str__arrL_2##str__arrL_3##str__arrL_4##str__arrL_5##"), true) 
    @Assert(strRes.size, 838888)

    @Assert(returnFlag, 0)
  }

}