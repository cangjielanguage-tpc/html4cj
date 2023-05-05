// 3rd_party_lib:soup4cj/build/soup4cj
//dependence:../util_test/createsourcedata.cj

from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/* 
  public static func padding(width: Int64, maxPaddingWidth: Int64): String
 */

@Test
public class StringUtilTest {
  let sourceDataIns:SourceData = SourceData()
  let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = sourceDataIns.generateSourceDataWithString()
  var res_arr:Array<String> = sourceDataIns.getStrData(12,"arr")[0]
  var strRes:String =""
  var returnFlag:Int64 =  0

  @TestCase
  func testStringUtil_paddingWithMaxPaddingWidth_01():Unit{ 
    // public static func padding(width: Int64, maxPaddingWidth: Int64): String
    strRes = StringUtil.padding(1,10)
    @Assert(strRes.size,1) 
    strRes = StringUtil.padding(20,20)
    @Assert(strRes.size,20) 

    var str = "^&$%$#()<>" 
    strRes = StringUtil.padding(2,10)+str+StringUtil.padding(10,11)+"end!"
    @Assert(strRes, "  ^&$%$#()<>          end!")
    @Assert(strRes.size,26) 

    try{
      strRes = StringUtil.padding(6,0)
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      returnFlag = 1
    }
    @Assert(strRes.size,0)

    @Assert(returnFlag, 0)
  }

  @TestCase
  func testStringUtil_paddingWithMaxPaddingWidth_02():Unit{ 
    returnFlag = -1
    try{
      strRes = StringUtil.padding(-2,10) // strings为空
    }catch(e1:Exception){
      println("e1:>> ${e1}")
      @Assert(e1.toString().contains("Exception: width must be >= 0"), true) 
      returnFlag = 0
    }

    try{
      strRes = StringUtil.padding(0,10) // width为0
    }catch(e2:Exception){
      println("e2:>> ${e2}")
      returnFlag = 1
    }
    @Assert(strRes.size,0) 

    try{
      strRes = StringUtil.padding(200,-1) // maxPaddingWidth 必须要大于等于-1，-1代表不限制长度
    }catch(e3:Exception){
      println("e3:>> ${e3}")
      returnFlag = 2
    }
    @Assert(strRes.size,200)

    try{
      strRes = StringUtil.padding(65,52) // width > maxPaddingWidth 填充的空格数 = maxPaddingWidth
    }catch(e4:Exception){
      println("e4:>> ${e4}")
      returnFlag = 3
    }
    @Assert(strRes.size,52)

    @Assert(returnFlag, 0)
  }

}