// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/*
   public static func unescapeEntities(string: String, inAttribute: Bool): String
 */
@Test
public class ParserTest {
    let sourceDataIns: SourceData = SourceData()
    let HTMLStr: ArrayList<String> = sourceDataIns.generateHTMLStr()
    var strRes: String = ""
    var htmlStr: String = "<html> <head></head> <body> <div id='pseudo'> <p>test_1</p> <div id='type'> <span>1</span> </div> </div> </body> </html>"
    
    @TestCase
    func testParser_unescapeEntities_01(): Unit {
        strRes = Parser.unescapeEntities(htmlStr,true) 
        @Assert(sourceDataIns.parseString(strRes,false),"<html> <head></head> <body> <div id='pseudo'> <p>test_1</p> <div id='type'> <span>1</span> </div> </div> </body> </html>") 
        strRes = Parser.unescapeEntities(htmlStr,false) //同java
        @Assert(sourceDataIns.parseString(strRes,false),"<html> <head></head> <body> <div id='pseudo'> <p>test_1</p> <div id='type'> <span>1</span> </div> </div> </body> </html>") 
        htmlStr ="""
                 """
        strRes = Parser.unescapeEntities(htmlStr,false) //同java
        @Assert(sourceDataIns.parseString(strRes,false),"")
    }

    @TestCase
    func testParser_unescapeEntities_02(): Unit {
        htmlStr = "<12> id='pseudo'> </?!>"
        strRes = Parser.unescapeEntities(htmlStr,true) 
        // println("str_:>>21 ${strRes}")
        @Assert(sourceDataIns.parseString(strRes,false),"<12> id='pseudo'> </?!>") 
        strRes = Parser.unescapeEntities(htmlStr,false) //同java
        @Assert(sourceDataIns.parseString(strRes,false),"<12> id='pseudo'> </?!>") 
        htmlStr ="""
                    你好仓颉！【】|</<>>
                 """
        strRes = Parser.unescapeEntities(htmlStr,true) //同java
        @Assert(sourceDataIns.parseString(strRes,false),"你好仓颉！【】|</<>>")
    }

}
