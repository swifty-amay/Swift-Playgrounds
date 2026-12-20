import Playgrounds
import Foundation
#Playground {
    protocol SomeProtocol {
        init(someParameter: Int)
    }
    
    class SomeClass: SomeProtocol {
         required init(someParameter: Int) {
            // initializer implementation goes here
        }
    }
    //remove required and see the error
    //Hence, if a class is conforming to a protocol and if that protocol requires an initialiser then that initializer must be marked with required in that conforming class.
    
    class MemoryStorage<T>: Storage{
        private var items: [T] = []
        
        func save(_ item: T) {
            items.append(item)
        }
        func loadAll() -> [T] {
            items
        }
        func removeAll() {
            items.removeAll()
        }
        func saveAll<S: Storage>(_ items: [S.Item], into storage: S){
            for item in items { storage.save(item) }
        }
    }
    
    class UserDefaultStorage: Storage{
       
        typealias Item = String
        private let key = "savedStrings"
        func save(_ item: String){
            var current = loadAll()
            current.append(item)
            UserDefaults.standard.set(current, forKey: key)
        }
        
        func loadAll() -> [String]{
            UserDefaults.standard.stringArray(forKey: key) ?? []
        }
        
        func removeAll() {
            UserDefaults.standard.removeObject(forKey: key)
        }
    }
    
    let memory = MemoryStorage<Int>()
    memory.save(10)
    memory.save(20)
    memory.save(30)
    print(memory.count)
    print(memory.loadAll())
    
    let defaults = UserDefaultStorage()
    defaults.save("amay")
    print(defaults.isEmpty)
    print(defaults.loadAll())
    defaults.removeAll()
    print(defaults.loadAll())
    
    let x: any Storage = MemoryStorage<Int>()
    //with any Storage as a type we can only use methods that do not involve Item, and methods that return Item but we get back them as Any
    //we can't use methods that uses Item(try writing x.save(5) and read the error)
}


protocol Storage {
    associatedtype Item
    func save(_ item: Item)
    func loadAll() -> [Item]
    func removeAll()
}

extension Storage{
    var count: Int{
        loadAll().count
    }
    var isEmpty: Bool{
        loadAll().isEmpty
    }
    
    
}

