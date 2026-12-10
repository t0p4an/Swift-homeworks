import UIKit

//1. Создать 2 протокола:
    //1. "StartWriteCode" со свойствами: время, количество кода. И функцией writeCode()
    //2. "EndWriteCode" с функцией: stopCoding()

protocol StartWriteCode: AnyObject {
    var time: Int { get }
    var countOfCode: Int { get }
    
    func writeCode()
}

protocol EndWriteCode: AnyObject {
    func stopCoding()
}

//3. И класс: Разработчик, у которого есть свойства - количество программ написанных, специализация(ios, android, web может быть несколько). Разработчику подключаем два этих протокола. Задача: вывести в консоль сообщения - "Разработка началась. Пишем код" и "Работа закончена".

class Developer: StartWriteCode, EndWriteCode {
    
    // Свойства протокола StartWriteCode
    var time: Int
    var countOfCode: Int
    
    // Собственные свойства разработчика
    var countOfPrograms: Int
    var specialization: [String]
    
    init(time: Int, countOfCode: Int, countOfPrograms: Int, specialization: [String]) {
        self.time = time
        self.countOfCode = countOfCode
        self.countOfPrograms = countOfPrograms
        self.specialization = specialization
    }
    
    func writeCode() {
        print("Разработка началась. Пишем код")
    }
    
    func stopCoding() {
        print("Работа закончена")
    }
}

let developer = Developer(time: 5, countOfCode: 1000, countOfPrograms: 10, specialization: ["ios", "android"])

developer.writeCode()
developer.stopCoding()
