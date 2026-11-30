import Playgrounds

final class Person {
    let name: String
    var child: Son?

    init(name: String) {
        self.name = name
        print("Person init: \(name)")
    }

    deinit {
        print("Person deinit: \(name)")
    }
}

final class Son {
    let name: String
    weak var parent: Person?

    init(name: String) {
        self.name = name
        print("Son init: \(name)")
    }

    deinit {
        print("Son deinit: \(name)")
    }
}

#Playground {
    var parent: Person? = Person(name: "Олег")
    var son: Son? = Son(name: "Андрій")

    parent?.child = son
    son?.parent = parent

    print("Зворотне посилання parent є слабким")

    parent = nil
    son = nil

    print("Зовнішні змінні отримали nil")
}
