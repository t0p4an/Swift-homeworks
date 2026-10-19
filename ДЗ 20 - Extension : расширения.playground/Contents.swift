import UIKit

//1. Расширить String, чтобы мы могли получать целочисленное значение из строки (неопциональное (0, если не получилось преобразовать) и опциональное)

extension String {
    var intValue: Int {
        Int(self) ?? 0
    }
}

var string: String = "123"
string.intValue

//2. Расширить Int и добавить 3 метода возведение в квадрат, куб, степень

extension Int {
    func square() -> Int {
        self * self
    }
    
    func cube() -> Int {
        self * self * self
    }
    
    func power(of: Int) -> Int {
        if of == 0 {
            return 1
        } else {
            return self * power(of: of - 1)
        }
    }
}

var int = 3

int.square()
int.cube()
int.power(of: 2)

//3. Расширить еще 3 структуры на свой вкус так, чтобы появилось какое-то удобство у расширение. Например, extension string, которое делает все буквы в нем с маленькими

extension String {
    var lowercase: String {
        self.lowercased()
    }
}

let text = "ПРИВЕТ"
text.lowercased()

extension String {
    var isBlank: Bool {
        trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}

let text1 = "  "
text1.isBlank

extension String {
    var trimmed: String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

let text2 = "Привет   "
text2.trimmed

//4. Добавьте свойство (проперти), которое возвращает количество символов в числе

extension Int {
    var lengh: Int {
        String(abs(self)).count
    }
}

let number = 1234
number.lengh

//4. Добавить метод который говорит число положительное или отрицательное

extension Int {
    var isPositive: Bool {
        self > 0
    }
    
    var isNegative: Bool {
        self < 0
    }
    
    var isZero: Bool {
        self == 0
    }
}

number.isNegative
