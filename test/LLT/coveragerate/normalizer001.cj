// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

main(): Int64 {
    var normalizer: Normalizer = Normalizer()
    Normalizer.normalize(" Abcde ")
    Normalizer.normalize(" Abcde ", true)
    Normalizer.normalize(" Abcde ", false)
    println(Normalizer.normalize(" Abcde "))
    println(Normalizer.normalize(" Abcde ", true))
    println( Normalizer.normalize(" Abcde ", false))

    return 0
}
