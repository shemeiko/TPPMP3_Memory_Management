import Playgrounds

final class Operand {
    let number: Int
    var operand: Operand?
    var sum: (() -> Int?)?

    init(_ number: Int) {
        self.number = number
        print("Operand init: \(number)")
    }

    func configureSum(useWeakCapture: Bool) {
        if useWeakCapture {
            sum = { [weak self] in
                guard let owner = self else {
                    return nil
                }

                guard let other = owner.operand else {
                    return nil
                }

                return owner.number + other.number
            }
        } else {
            sum = {
                guard let other = self.operand else {
                    return nil
                }

                return self.number + other.number
            }
        }
    }

    deinit {
        print("Operand deinit: \(number)")
    }
}

func demonstrateSum(useWeakCapture: Bool) {
    let first = Operand(8)
    let second = Operand(13)

    first.operand = second
    first.configureSum(useWeakCapture: useWeakCapture)

    if let value = first.sum?() {
        print("Сума: \(value)")
    }
}

#Playground {
    print("Варіант із сильним захопленням")
    demonstrateSum(useWeakCapture: false)

    print("Варіант із weak")
    demonstrateSum(useWeakCapture: true)

    print("Кінець перевірки")
}
