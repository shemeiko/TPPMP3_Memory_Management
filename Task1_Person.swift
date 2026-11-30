import Playgrounds

final class Person {
    let name: String

    init(name: String) {
        self.name = name
        print("Person init: \(name)")
    }

    deinit {
        print("Person deinit: \(name)")
    }
}

#Playground {
    var person: Person? = Person(name: "Олег")

    print("Об’єкт існує: \(person != nil)")

    person = nil

    print("Посилання person видалено")

    do {
        let localPerson = Person(name: "Ірина")
        print("Усередині do: \(localPerson.name)")
    }

    print("Вийшли з do")
}
