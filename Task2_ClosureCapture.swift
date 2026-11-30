import Playgrounds

enum CaptureMode {
    case strong
    case weakReference
    case unownedReference
}

final class Operand {
    let number: Int
    var aBlock: (() -> Void)?

    init(_ number: Int, captureMode: CaptureMode) {
        self.number = number
        print("Operand init: \(number)")

        switch captureMode {
        case .strong:
            aBlock = {
                print("Подвоєне: \(self.number * 2)")
            }

        case .weakReference:
            aBlock = { [weak self] in
                guard let owner = self else {
                    return
                }

                print("Подвоєне: \(owner.number * 2)")
            }

        case .unownedReference:
            aBlock = { [unowned self] in
                print("Подвоєне: \(self.number * 2)")
            }
        }

        aBlock?()
    }

    deinit {
        print("Operand deinit: \(number)")
    }
}

func demonstrate(_ number: Int, mode: CaptureMode) {
    var item: Operand? = Operand(number, captureMode: mode)

    print("Об’єкт створено: \(item != nil)")
    item = nil
    print("Змінна містить nil: \(item == nil)")
}

#Playground {
    print("Сильне захоплення")
    demonstrate(10, mode: .strong)

    print("Слабке захоплення")
    demonstrate(20, mode: .weakReference)

    print("Unowned-захоплення")
    demonstrate(30, mode: .unownedReference)
}
