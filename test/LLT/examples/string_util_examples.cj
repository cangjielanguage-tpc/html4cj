// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import collection.ArrayList

main(): Int64 {
    if (StringUtil.join(ArrayList<String>([""]), " ").equals("")) {
        println("pass1")
    }
    if (StringUtil.padding(0).equals("")) {
        println("pass2")
    }
    if (StringUtil.isBlank("")) {
        println("pass3")
    }

    return 0
}
