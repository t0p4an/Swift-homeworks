import UIKit
import Foundation

// MARK: - Модели со вложенными структурами

struct Address: Codable {
    let city: String
    let street: String
    let zipCode: String
}

struct Company: Codable {
    let name: String
    let employeesCount: Int
    let isRemote: Bool
}

struct User: Codable {
    let id: Int
    let name: String
    let email: String
    let hobbies: [String]
    let address: Address          // вложенная структура
    let company: Company          // вложенная структура
}

// MARK: - Создаём экземпляр модели

let user = User(
    id: 1,
    name: "Иван",
    email: "ivan@example.com",
    hobbies: ["плавание", "шахматы", "iOS"],
    address: Address(city: "Москва", street: "Тверская", zipCode: "125009"),
    company: Company(name: "Apple", employeesCount: 100_000, isRemote: true)
)

// MARK: - Кодируем модель в JSON и печатаем в консоль

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys] // читаемый вид + сортировка ключей

do {
    let jsonData = try encoder.encode(user)

    // Превращаем Data в строку и выводим в консоль
    if let jsonString = String(data: jsonData, encoding: .utf8) {
        print("=== JSON (кодирование) ===")
        print(jsonString)
    }
} catch {
    print("Ошибка кодирования: \(error)")
}

// MARK: - Декодируем JSON обратно в модель

let jsonString = """
{
    "id": 2,
    "name": "Мария",
    "email": "maria@example.com",
    "hobbies": ["рисование", "бег"],
    "address": {
        "city": "Санкт-Петербург",
        "street": "Невский",
        "zipCode": "191025"
    },
    "company": {
        "name": "Google",
        "employeesCount": 150000,
        "isRemote": false
    }
}
"""

let decoder = JSONDecoder()

do {
    let jsonData = Data(jsonString.utf8)
    let decodedUser = try decoder.decode(User.self, from: jsonData)

    print("\n=== Модель (декодирование) ===")
    print("id: \(decodedUser.id)")
    print("name: \(decodedUser.name)")
    print("email: \(decodedUser.email)")
    print("hobbies: \(decodedUser.hobbies)")
    print("address: \(decodedUser.address.city), \(decodedUser.address.street), \(decodedUser.address.zipCode)")
    print("company: \(decodedUser.company.name), сотрудников: \(decodedUser.company.employeesCount), remote: \(decodedUser.company.isRemote)")
} catch {
    print("Ошибка декодирования: \(error)")
}

// MARK: - Задание 1: декодировать модельку из JSON в структуру

struct Product: Codable {
    let title: String
    let price: Double
    let inStock: Bool
    let categories: [String]
    let specifications: Specifications   // вложенная структура
}

struct Specifications: Codable {
    let manufacturer: String
    let weight: Double
}

let productJSON = """
{
    "title": "iPhone 15",
    "price": 999.99,
    "inStock": true,
    "categories": ["Смартфоны", "Электроника"],
    "specifications": {
        "manufacturer": "Apple",
        "weight": 171.0
    }
}
"""

do {
    let productData = Data(productJSON.utf8)
    let product = try decoder.decode(Product.self, from: productData)

    print("\n=== Декодирование JSON в структуру ===")
    print("title: \(product.title)")
    print("price: \(product.price)")
    print("inStock: \(product.inStock)")
    print("categories: \(product.categories)")
    print("specifications: \(product.specifications.manufacturer), вес: \(product.specifications.weight) г")
} catch {
    print("Ошибка декодирования: \(error)")
}

// MARK: - Задание 2: Codable-структура — сначала закодировать, потом декодировать в тот же тип

struct Car: Codable {
    let brand: String
    let model: String
    let year: Int
    let engine: Engine   // вложенная структура
}

struct Engine: Codable {
    let volume: Double
    let horsePower: Int
}

// Создаём структуру
let car = Car(
    brand: "BMW",
    model: "M3",
    year: 2024,
    engine: Engine(volume: 3.0, horsePower: 510)
)

do {
    // 1. Кодируем структуру в JSON
    let carData = try encoder.encode(car)
    if let carJSON = String(data: carData, encoding: .utf8) {
        print("\n=== Кодирование структуры в JSON ===")
        print(carJSON)
    }

    // 2. Декодируем JSON обратно в структуру того же типа
    let decodedCar = try decoder.decode(Car.self, from: carData)
    print("\n=== Декодирование обратно в тот же тип ===")
    print("\(decodedCar.brand) \(decodedCar.model), \(decodedCar.year)")
    print("Двигатель: \(decodedCar.engine.volume) л, \(decodedCar.engine.horsePower) л.с.")
} catch {
    print("Ошибка: \(error)")
}
