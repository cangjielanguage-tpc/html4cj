// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*
from std import unittest.*
from std import unittest.testmacro.*

main(): Int64 {
    let doc = Soup4cj.parse("<div>")
    try{
        doc.select(" ")
    }catch(e:SelectorParseException){
        if(e.message == "Could not parse query '': unexpected token at ''"){
            return 0
        }
    }
    return -1
}

