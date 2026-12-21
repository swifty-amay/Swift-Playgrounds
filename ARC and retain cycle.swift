import Playgrounds

#Playground {
//    class Person{
//        let name: String
//        weak var apartment: Apartment?
//        init(name: String) {
//            self.name = name
//        }
//        deinit {
//            print("Person \(name) deinitialised")
//        }
//    }
//
//    class Apartment{
//        let unit: String
//        weak var tenant: Person?
//        init(unit: String){
//            self.unit = unit
//        }
//        deinit {
//            print("Apartment \(unit) deinitialised")
//        }
//    }
//
//    func cycleDemo() {
//        print("Inside cycleDemo")
//        let john = Person(name: "John")
//        let unit4 = Apartment(unit: "4A")
//        john.apartment = unit4
//        unit4.tenant = john
//        print("end of cycleDemo")
//    }
//
//    cycleDemo()
    
    class Downloader{
        var name = "Downloader"
        var onFinish: (() -> Void)?
        
        func setup(){
            onFinish = {[weak self] in
                print(self?.name ?? "gone")
            }
        }
        deinit { print("Downloader deinitialized") }
    }
    var savedClosure: (() -> Void)?
    func closureDemo() {
        let d = Downloader()
        d.setup()
        savedClosure = d.onFinish
    }
    
    closureDemo()
    print("Calling closure now")
    savedClosure?()
    
    
    
    
    
    //Uncomment and see the warning, happens when there is no strong reference and only a weak reference
//    class Person {
//        let name: String
//        init(name: String) { self.name = name }
//        deinit { print("Person \(name) deinitialized") }
//    }
//
//    class Apartment {
//        let unit: String
//        weak var tenant: Person?
//        init(unit: String) { self.unit = unit }
//        deinit { print("Apartment \(unit) deinitialized") }
//    }
//
//    func tooEarly() {
//        let unit4 = Apartment(unit: "4A")
//        unit4.tenant = Person(name: "John")   // no strong reference to this Person
//        print("tenant is \(String(describing: unit4.tenant))")
//    }
//    tooEarly()

}
