import UIKit

// ДЗ 25 - Приближённая задача к автотесту. Пишем свой первый автотест!

// MARK: - 1. Базовый класс Element

// От него наследуются все элементы: кнопки, лейблы, страницы и т.д.
// Содержит только одно поле - accessibilityIdentifier. По нему и будем искать нужный элемент.
class Element: CustomStringConvertible {
    let accessibilityIdentifier: String

    init(accessibilityIdentifier: String) {
        self.accessibilityIdentifier = accessibilityIdentifier
    }

    // Как элемент выглядит в консоли. Пригодится, чтобы напечатать иерархию экрана
    var description: String {
        "<\(type(of: self))> identificator = \"\(accessibilityIdentifier)\""
    }
}

// MARK: - Контейнер элементов

// Протокол для всего, что хранит внутри себя другие элементы: страница с элементами экрана,
// кнопка с иконкой внутри. Поиск и добавление элементов пишем здесь один раз для всех контейнеров.
protocol ElementContainer: AnyObject {
    var elements: [Element] { get set }
}

extension ElementContainer {

    // Добавить элемент в контейнер
    func add(_ element: Element) {
        elements.append(element)
    }

    // Найти элемент по accessibilityIdentifier. Ищем среди своих элементов,
    // а если элемент сам контейнер (например, кнопка) - заглядываем и внутрь него
    func element(with identifier: String) -> Element? {
        for child in elements {
            if child.accessibilityIdentifier == identifier {
                return child
            }
            if let container = child as? ElementContainer,
               let found = container.element(with: identifier) {
                return found
            }
        }
        return nil
    }

    // Найти элемент нужного типа (Label, Button, TextField...).
    // Если элемента на странице нет - останавливаем тест с понятной причиной
    func find<T: Element>(_ type: T.Type, with identifier: String) -> T {
        guard let found = element(with: identifier) as? T else {
            fatalError("Элемент \"\(identifier)\" не найден")
        }
        return found
    }

    // Напечатать иерархию элементов контейнера
    func printHierarchy(indent: String = "") {
        for child in elements {
            print("\(indent)|—— \(child)")
            if let container = child as? ElementContainer {
                container.printHierarchy(indent: indent + "    ")
            }
        }
    }
}

// MARK: - 2. Наследники Element: у каждого свои свойства и методы

// Icon - иконка. В иерархии из задания у иконок нет идентификатора, только имя
class Icon: Element {
    let iconName: String

    init(iconName: String) {
        self.iconName = iconName
        super.init(accessibilityIdentifier: "")
    }

    override var description: String {
        "<Icon> iconName = \"\(iconName)\""
    }
}

// Label - надпись на экране, хранит свой текст
class Label: Element {
    var text: String

    init(text: String, accessibilityIdentifier: String) {
        self.text = text
        super.init(accessibilityIdentifier: accessibilityIdentifier)
    }

    override var description: String {
        "<Label> text = \"\(text)\"; identificator = \"\(accessibilityIdentifier)\""
    }
}

// TextField - поле ввода
class TextField: Element {
    var placeholder: String
    var text: String
    var isSecured: Bool

    init(placeholder: String, text: String = "", accessibilityIdentifier: String, isSecured: Bool) {
        self.placeholder = placeholder
        self.text = text
        self.isSecured = isSecured
        super.init(accessibilityIdentifier: accessibilityIdentifier)
    }

    // Вводим текст в поле
    func typeText(_ input: String) {
        text = input
        // В поле для пароля текст скрыт, поэтому вместо него печатаем точки
        let printedText = isSecured ? String(repeating: "•", count: input.count) : input
        print("В поле \"\(accessibilityIdentifier)\" введён текст: \(printedText)")
    }

    override var description: String {
        "<TextField> placeholder = \"\(placeholder)\"; text = \"\(text)\"; identificator = \"\(accessibilityIdentifier)\"; isSecured = \(isSecured)"
    }
}

// Button - кнопка, умеет обрабатывать нажатие tap. Внутри кнопки могут лежать элементы, например иконка
class Button: Element, ElementContainer {
    var elements: [Element] = []

    func tap() {
        print("Tap по кнопке \"\(accessibilityIdentifier)\"")
    }
}

// MARK: - BasePage

// BasePage - контейнер, в котором хранится массив с Element'ами.
// Сам тоже наследник Element, поэтому у страницы есть свой accessibilityIdentifier
class BasePage: Element, ElementContainer {
    var elements: [Element] = []
}

// MARK: - 3. Экран ProfilePage - наследник BasePage, наполненный элементами

class ProfilePage: BasePage {

    // Элементы страницы ищутся по accessibilityIdentifier, все идентификаторы собраны здесь
    var loginTextField: TextField { find(TextField.self, with: "login-input-textfield") }
    var passwordTextField: TextField { find(TextField.self, with: "password-input-textfield") }
    // Кнопка "Войти" - cool-button-2 (внутри иконка lock), заголовок кнопки - лейбл button-login-label
    var loginButton: Button { find(Button.self, with: "cool-button-2") }
    // Кнопка "Закрыть" - close-button (внутри иконка close), заголовок кнопки - лейбл button-close-label
    var closeButton: Button { find(Button.self, with: "close-button") }

    init() {
        super.init(accessibilityIdentifier: "profile-page")
        setupElements()
    }

    // Наполняем экран элементами по иерархии из задания
    private func setupElements() {
        // |—— <Icon> iconName = "login_icon"
        add(Icon(iconName: "login_icon"))

        // |—— <Label> text = "Вход"; identificator = "login-label";
        add(Label(text: "Вход", accessibilityIdentifier: "login-label"))

        // |—— <TextField> placeholder = "Логин"; text = ""; identificator = "login-input-textfield"; isSecured = false
        add(TextField(placeholder: "Логин", text: "", accessibilityIdentifier: "login-input-textfield", isSecured: false))

        // |—— <TextField> placeholder = "Пароль"; text = ""; identificator = "password-input-textfield"; isSecured = true
        add(TextField(placeholder: "Пароль", text: "", accessibilityIdentifier: "password-input-textfield", isSecured: true))

        // |—— <Button> identificator = "cool-button-1"; *можно сделать tap по кнопке*
        //       |—— <Icon> iconName = "question"
        let questionButton = Button(accessibilityIdentifier: "cool-button-1")
        questionButton.add(Icon(iconName: "question"))
        add(questionButton)

        // |—— <Button> identificator = "cool-button-2"; *можно сделать tap по кнопке*
        //       |—— <Icon> iconName = "lock"
        let lockButton = Button(accessibilityIdentifier: "cool-button-2")
        lockButton.add(Icon(iconName: "lock"))
        add(lockButton)

        // |—— <Label> text = "Войти"; identificator = "button-login-label";
        add(Label(text: "Войти", accessibilityIdentifier: "button-login-label"))

        // |—— <Button> identificator = "close-button"; *можно сделать tap по кнопке*
        //       |—— <Icon> iconName = "close"
        let closeIconButton = Button(accessibilityIdentifier: "close-button")
        closeIconButton.add(Icon(iconName: "close"))
        add(closeIconButton)

        // |—— <Label> text = "Закрыть"; identificator = "button-close-label";
        add(Label(text: "Закрыть", accessibilityIdentifier: "button-close-label"))
    }
}

// MARK: - 4. Автотест

// Кейс:
// 1. Необходимо в профиле ввести логин и пароль
// 2. Нажать на кнопку Войти (должно что-то напечататься в консоль)
// 3. Подождать 3 секунды
// 4. Нажать на кнопку Закрыть (должно что-то напечататься в консоль)
func testProfileLogin(_ profilePage: ProfilePage) {
    let login = "ivi_user"
    let password = "qwerty123"

    print("=== Автотест: вход в профиль ===")

    // Шаг 1. Вводим логин и пароль
    print("Шаг 1. Вводим логин и пароль")
    profilePage.loginTextField.typeText(login)
    profilePage.passwordTextField.typeText(password)

    // Шаг 2. Нажимаем на кнопку "Войти"
    print("Шаг 2. Нажимаем на кнопку \"Войти\"")
    profilePage.loginButton.tap()

    // Шаг 3. Ждём 3 секунды
    print("Шаг 3. Ждём 3 секунды")
    Thread.sleep(forTimeInterval: 3)

    // Шаг 4. Нажимаем на кнопку "Закрыть"
    print("Шаг 4. Нажимаем на кнопку \"Закрыть\"")
    profilePage.closeButton.tap()

    // Проверяем, что логин и пароль действительно введены в поля
    let isPassed = profilePage.loginTextField.text == login
        && profilePage.passwordTextField.text == password
    print(isPassed ? "✅ Тест пройден" : "❌ Тест провален")
}

// Создаём экран профиля и печатаем его иерархию - проверяем, что все элементы на месте
let profilePage = ProfilePage()
print("=== Иерархия элементов ProfilePage ===")
profilePage.printHierarchy()

// Запускаем автотест
testProfileLogin(profilePage)
