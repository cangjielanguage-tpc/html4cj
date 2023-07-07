// 3rd_party_lib:soup4cj/build/soup4cj
// 3rd_party_lib_ohos:soup4cj/build/aarch64-linux-ohos/soup4cj
//dependence:../util_test/createsourcedata.cj
from soup4cj import soup4cj.*
from std import unittest.*
from std import collection.*

/*
   public init(baseUri: String)
   public static func createShell(baseUri: String): Document
   public func expectForm(cssQuery: String): ?FormElement
 */
@Test
public class DocumentTest {
    let sourceDataIns: SourceData = SourceData()
    var strRes: String = ""
    var returnFlag:Int16 = -1

    @TestCase
    func testDocument_expectForm_01(): Unit {
        var html: String =
            "<!DOCTYPE html> <html> <head> <title>文档标题</title> </head> <body> <h1>我的第一个HTML页面</h1> <p>我的第一个段落。</p> </body> </html>"
        var doc: Document = Soup4cj.parse(html)
        // public func expectForm(cssQuery: String): ?FormElement
        try {
            doc.expectForm("表单")
        }catch (e1:Exception) {
            @Assert(e1.toString().contains("No form elements matched the query '表单' in the document"),true)
        }

        var doc_2: Document = Document("")
        try {
            doc_2.expectForm("#form")
        }catch (e1:Exception) {
            @Assert(e1.toString().contains("No form elements matched the query '#form' in the document"),true)
             returnFlag = 0
        }

        let html_2: String =
            "<body> <form id=\"001\" action=\"click\"> <input type=\"checkbox\" name=\"vehicle\">我想要小牛<br> <input type=\"checkbox\" name=\"vehicle\" >我只有两块钱<br> <input type=\"checkbox\" name=\"vehicle\" value=\"Bike\">要啥自行车 </form> </body>"
        var doc_3: Document = Soup4cj.parse(html_2)
        strRes = doc_3.expectForm("#001").getOrThrow().toString()
        @Assert(sourceDataIns.parseString(strRes),"<formid=\"001\"action=\"click\"><inputtype=\"checkbox\"name=\"vehicle\">我想要小牛<br><inputtype=\"checkbox\"name=\"vehicle\">我只有两块钱<br><inputtype=\"checkbox\"name=\"vehicle\"value=\"Bike\">要啥自行车</form>")

        @Assert(returnFlag,0)
    }

    @TestCase
    func testDocument_forms_02(): Unit {
        strRes = ""
        returnFlag = -1
        let html_1: String =
            "<body> <form id= <> action=click> <input type=checkbox name=vehicle>我想要小牛<br> <表单 id= 算了吧><input type=checkbox name=vehicle value=Bike>要啥自行车 </form> </body>"
        var doc_1: Document = Soup4cj.parse(html_1)
        try {
            doc_1.expectForm("#算了吧")
        }catch (e1:Exception) {
            @Assert(e1.toString().contains("No form elements matched the query '#算了吧' in the document"),true)
        }

        try {
            strRes = doc_1.expectForm("#<>").getOrThrow().toString()
        }catch (e1:Exception) {
            println("e:21> ${e1.toString()}")   // String must not be empty  java
            @Assert(e1.toString().contains("String must not be empty"),true)
        }

        let html_2: String =
            "<body> <form> <input name=vehicle><form><input>我想要小牛<br> <form id= 算了吧><input type=checkbox name=vehicle value=Bike>要啥自行车 </form> </body>"
        var doc_2: Document = Soup4cj.parse(html_2)
         try {
            strRes = doc_2.expectForm("[name = vehicle]").getOrThrow().toString()
        }catch (e1:Exception) {
            println("e:22> ${e1.toString()}")   
            @Assert(e1.toString().contains("No form elements matched the query '[name = vehicle]' in the document"),true)
            returnFlag = 0
        }

        @Assert(returnFlag,0)
    }
    
}
