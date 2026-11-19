import UIKit

//1. Реализовать структуру IOSCollection и создать в ней copy on write

struct Identifier {
    var id = 1
}

class Ref<T> {
    var value: T
    
    init(value: T) {
        self.value = value
    }
}

struct IOSCollection<T> {
    var ref: Ref<T>
    
    init(value: T) {
        self.ref = Ref(value: value)
    }
    
    var value: T {
        get {
            ref.value
        }
        
        set {
            guard isKnownUniquelyReferenced(&ref) else {
                ref = Ref(value: newValue)
                return
            }
            ref.value = newValue
        }
    }
}

var id = Identifier()
var container = IOSCollection(value: id)
var container1 = container

print(container.ref === container1.ref)

container1.value.id = 10

print(container.value.id)
print(container1.value.id)

print(container.ref === container1.ref)

//2. Создать протокол Hotel с инициализатором который принимает roomCount, после создать class HotelAlfa добавить свойство roomCount и подписаться на этот протокол

protocol Hotel {
    init(roomCount: Int)
}

class HotelAlfa: Hotel {
    var roomCount: Int
    
    required init(roomCount: Int) {
        self.roomCount = roomCount
    }
}

//3. Создать protocol GameDice у него {get} свойство numberDice далее нужно расширить Int так чтобы, когда мы напишем такую конструкцию "let diceCoub = 4 \n diceCoub.numberDice" в консоле мы увидели такую строку - "Выпало 4 на кубике"

protocol GameDice {
    var numberDice: String { get }
}

extension Int: GameDice {
    var numberDice: String {
        "Выпало \(self) на кубике"
    }
}

let diceCount = 4
print(diceCount.numberDice)

//4. Создать протокол с одним методом и 2мя свойствами одно из них сделать явно optional, создать класс, подписать на протокол и реализовать только 1 обязательное свойство

protocol TestProtocol {
    func testFunc() -> String
    
    var testVar: String { get }
    var testOptionalVar: String? { get }
}

extension TestProtocol {
    var testOptionalVar: String? { nil }
    
    func testFunc() -> String {
        return "Метод по умолчанию"
    }
}

class TestClass: TestProtocol {
    var testVar = "Обязательное свойство"
}




