from std import random.*

public class SourceData <:Collection<String>{
    var memberStr: String
    public init(){
        this.memberStr = "enter"
    }
    public init(enter:String){
        this.memberStr = enter
    }

    let s1: String = ""
    public let s2 = "Hello Cang!@#$%^&*()_+:<>?|jie Lang"
    let s3 = "\"Hello Cangjie Lang\""
    let s4 = "Hello Cangjie Lang\n"
    public let s5 = "你好仓颉！【】"

    public let s6: String = """
                    """
    public let s7 = """
                Hello,
                Cangjie Lang
            """

    let s8: String = #""#
    public let s9 = ##"你好\n"##
    public let s10 = ###"
                Hello,
                Cangjie
                Lang
            "###        


    public func generateSourceDataWithString():(Array<String>,ArrayList<String>,HashSet<String>){
        let str_1:String = s1 + s3 + s5  //单+单
        let str_2:String = s2 + s4 + s7 + s9 //单+多
        let str_3:String = s7 + s8 + s9 + s10 //多+多
        let str_4:String = "插值==>${s5}::${s10}" //插值
        let strArr_D1:Array<String> = Array<String>([s1,s3,s5,s9,s7,str_4,s10,str_3,str_1,str_2,str_4,s8])
        let strArrL_D1:ArrayList<String> = ArrayList<String>([str_1,str_2,str_3,str_4])
        let strSet_D1:HashSet<String> = HashSet<String>([s1,s3,s5,str_1,str_2,str_4,s8])
        let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = (strArr_D1,strArrL_D1,strSet_D1)
        return tuple_res
    }

    public func getStrData(enter:Int64,resType:String) :(Array<String>,ArrayList<String>,HashSet<String>){
        let baseStr: String = "str_"
        var resArr: Array<String> = Array<String>(enter,item:"Q")
        var resArrL: ArrayList<String> = ArrayList<String>()
        var resSet: HashSet<String> = HashSet<String>(enter)
        match(resType){
            case "arr" => 
                for(i in 0..enter){
                    resArr[i] = "${baseStr}_arr_${i}"
                }

            case "arrL" => 
                for(j in 0..enter){
                    resArrL.append("${baseStr}_arrL_${j}")
                }

            case "set" => 
                for(k in 0..enter){
                    resSet.put("${baseStr}_set_${k}") 
                }

            case _  => println("毁灭吧，累了")
            
        }
        let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = (resArr,resArrL,resSet)
        return tuple_res
    }

    public func getRandomString(enter:Int64):String{
        var resStr:String = "str_start"
        let m: Random = Random()
        for(i in 0..enter){
            resStr += ":> ${m.nextInt64().toString()}"
        }
        return resStr
    }

    public func getLargeString(enter:Int64):String{
        var baseStr:String = "str_start>let tuple_res:(Array<String>,ArrayList<String>,HashSet<String>) = (resArr,resArrL,resSet)"
        var resStr:String = ""
        for(i in 0..enter){
            resStr += baseStr
        }
        return resStr
    }

    public prop let size: Int64 {
        get() {
            return this.memberStr.size
        }
    }

    public func isEmpty(): Bool{
        if(this.memberStr.size == 0){
            return true
        }
        return false
    }

    public func toArray(): Array<String>{
        var baseStr:String = this.memberStr
        var arrStr:Array<String> = Array<String>(baseStr.size,item:"")
        if(baseStr.size > 0){
            for(i in 0..baseStr.size){
                arrStr[i] = "start with ${baseStr.charAt(i).toString()}_${i}"
            }
            return arrStr
        }
        return arrStr
    }

    public func iterator(): Iterator<String>{
        return ArrayList<String>(toArray()).iterator()
    }


    public func parseString(enter:String):String{
        var str1 = enter
        return str1.replace("\n","").replace(" ","")

    }
        

}
