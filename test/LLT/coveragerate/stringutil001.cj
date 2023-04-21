// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var stringUtil: StringUtil = StringUtil()

    var s1: String = StringUtil.join(Array<String>(["one", "two", "three"]), " ")
    if (s1.equals("one two three")) {
        println("pass1")
    }
    StringUtil.inSorted("1", ["1", "2", "3"])
    StringUtil.inSorted("4", ["1", "2", "3"])
    if(StringUtil.startsWithNewline("")){
        return 1
    }
    if(!StringUtil.startsWithNewline("\n1")){
        return 1
    }
    if(StringUtil.startsWithNewline("123")){
        return 1
    }

    return 0
}
