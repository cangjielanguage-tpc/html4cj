// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    EscapeMode.xhtml.codepointForName("1")
    EscapeMode.xhtml.nameForCodepoint(10)
    if (EscapeMode.xhtml != EscapeMode.xhtml) {
        return 1
    } 
    if (EscapeMode.base != EscapeMode.base) {
        return 1
    }
    if (EscapeMode.extended != EscapeMode.extended) {
        return 1
    }  
    if (EscapeMode.xhtml == EscapeMode.base) {
        return 1
    }

    return 0
}
