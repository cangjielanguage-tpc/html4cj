// EXEC: cjc %import-path %L %l %f
// EXEC: ./main
from soup4cj import soup4cj.*

type Int = Int64
main() {
    test1()
    test2()
    test3()
    test4()
    test5()
    test6()

    return 0
}

func test1() {
    let list = LinkedList<Int>()
    list.append(3)
    list.prepend(1)
    list.insert(1, 2)
    println(list.getFirst())
    println(list.get(1))
    println(list.getLast())
    println("------")
    list.removeFirst()
    list.removeLast()
    list.prepend(5)
    list.append(7)
    list.set(1, 6)
    for (v in list) {
        println(v)
    }

    return 0
}

func test2() {
    let list = LinkedList<Int>()
    list.append(3)
    list.prepend(1)
    list.insert(1, 2)
    list.prepend(5)
    list.append(7)
    list.set(1, 6)
    list.set(1, 6)
    for (v in list) {
        println(v) // 5,6,2,3,7
    }
    list.remove(2)
    if (list.size != 4) { // 4
        return 1
    }
    if (list.isEmpty()) { //false
        return 1
    }

    return 0
}

func test3() {
    let list = LinkedList<Int>()
    try {
        list.getFirst()
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.getLast()
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.get(1)
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.set(3, 5)
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.remove(3)
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.removeFirst()
    } catch (e: Exception) {
        print("error")
    }
    try {
        list.removeLast()
    } catch (e: Exception) {
        print("error")
    }

    return 0
}

func test4() {
    let list = LinkedList<UInt8>()
    try {
        let aa1 = list.get(-1)
    } catch (e: Exception) {
        println("error")
    }
    try {
        let aa2 = list.set(-1, 6)
    } catch (e: Exception) {
        println("error")
    }
    list.prepend(6)
    list.prepend(8)
    list.prepend(1)
    list.set(0, 10)
    list.get(0)
    try {
        let aa3 = list.insert(-1, 7)
    } catch (e: Exception) {
        println("error")
    }
    try {
        let aa4 = list.insert(0, 6)
    } catch (e: Exception) {
        println("error")
    }
    list.getFirst()
    list.getLast()
    println(list.size)
    list.insert(3, 6)
    if (list.isEmpty()) {
        return 1
    }

    return 0
}

func test5() {
    let list = LinkedList<UInt8>()
    list.prepend(6)
    list.prepend(8)
    list.prepend(1)
    try {
        let aa1 = list.remove(-1)
    } catch (e: Exception) {
        println("error")
    }
    list.remove(0)
    list.removeLast()
    if (list.isEmpty()) {
        return 1
    }

    return 0
}

func test6() {
    let list: LinkedList<Int64> = LinkedList<Int64>()
    list.append(3)
    list.append(2)
    list.append(4)
    list.clear()
    let list1: LinkedList<Int64> = LinkedList<Int64>()
    list1.append(3)
    list1.append(2)
    list1.append(4)
    list.appendAll(list1)
    list.insert(1, 1)

    return 0
}
