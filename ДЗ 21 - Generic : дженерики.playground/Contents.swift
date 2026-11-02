import UIKit
import Foundation

//1. Создать любой Generic для классов, структур, методов, перечислений (по 1 на каждый)

class GenericClass<T> {
    var name: T
    
    init(name: T) {
        self.name = name
    }
}

struct GenericStruct<T> {
    var age: T
}

func genericFunc<T>(value: T) -> T {
    return value
}

genericFunc(value: 53)

//2. Написать функцию, которая принимает Generic объект и складывает в массив/словарь (на выбор)

var array: [Any] = []

@MainActor
func addToArray<T>(object: T) {
    array.append(object)
}

addToArray(object: 72)
addToArray(object: "Привет")

print(array)

//3. Написать класс на свое усмотрение (любые методы, проперти) универсального типа. Используя extension, расширить класс.

extension GenericClass {
    func printName() {
        print(name)
    }
}
