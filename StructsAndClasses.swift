import Playgrounds

#Playground {
    //structs are value types
    struct Book{
        var name: String
        let author: String
    }
    let b1 = Book(name: "The 48 Laws Of Power", author: "Robert Greene")
    var b2 = b1
    b2.name = "The Laws Of Human Nature"
    print("\(b1.name), \(b1.author)")
    print("\(b2.name), \(b1.author)")
    
    //Classes are reference types
    class Books{
        var name: String
        let author: String
        init(name: String, author: String) {
            self.name = name
            self.author = author
        }
    }
    let b3 = Books(name: "The 48 Laws Of Power", author: "Robert Greene")
    var b4 = b3
    print("\(b3.name), \(b3.author)")
    print("\(b4.name), \(b4.author)")
    b3.name = "The Laws Of Human Nature"
    print("\(b3.name), \(b3.author)")
    print("\(b4.name), \(b4.author)")
    
    //Escaping Closure i.e can be called after function exits but the same is not true for non-escaping closure(try to see the error after removing @escaping)
    var savedClosures: [() -> Void] = []

    func save(greet: @escaping () -> Void) {
        savedClosures.append(greet)   // stored, so it outlives the function
    }

    save { print("Saved closure 1") }
    save { print("Saved closure 2") }

    print("Nothing has run yet")
//    for closure in savedClosures { closure() }
    
    //Closure Captures
    
    //1. Default Capture
    var score = 0
    let printScore = {
        print("Score is \(score)")
        score += 1
    }
    score = 5
    print(score)
    printScore()
    
    //It prints count is 5.
    //By default a closure doesn't copy count, it keeps a live link to the variable. So it sees the latest value when it runs, not the value at the time the closure was created.
    print(score)
    
    
    
    
    //2. Capture list
    var count = 0

    let printCount = { [count] in
        print("Count is \(count)")
//        count += 1
    }

    count = 5
    printCount()   // what do you expect now?
    //It prints score is 0. The [score] makes the closure take a copy of the value at the moment the closure is created. Later changes to score don't affect it.
}
