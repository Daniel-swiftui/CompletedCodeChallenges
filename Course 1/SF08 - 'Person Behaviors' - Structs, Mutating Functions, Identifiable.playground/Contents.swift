//  🏔️ MTECH Code Challenge SF08: "Person Behaviors"
//  Concept: Practice creating structs, comparing two structs, and mutating struct values

//  Instructions:
    //  Create a Person value type with the following attributes and behaviors:
        //  Attributes: name, age, height, weight
        //  Behaviors:
            //  greeting: Print "Hello, my name is <name>, and I am <age> years old."
            //  birthday: Increase age by one
            //  growUp: Increase height by 0.1

//  ⌺ Black Diamond Challenge:
    //  Add a variable called bodyMassIndex. Set its initial value to 0. Assuming height is in meters and weight is in kilograms, compute the bodyMassIndex property any time height and weight change.

import Foundation

struct Person {
    let name: String
    var age: Int
    var height: Double
    var weight: Double
    var greeting: String = ""
    var birthday: Int = 0
    var growUp: Double = 0
    var bodyMassIndex: Double = 0
    
    init(name: String, age: Int, height: Double, weight: Double, greeting: String, birthday: Int, growUp: Double, bodyMassIndex: Double) {
        self.name = name
        self.age = age
        self.height = height
        self.weight = weight
        self.greeting = greeting
        self.birthday = birthday
        self.growUp = growUp
    }
    
    mutating func introduceYourSelf() -> String {
        greeting = "Hello, my name is \(name), and I am \(age) years old."
        return greeting
    }
    mutating func increaseAge() -> Int {
        birthday = age + 1
        return birthday
    }
    mutating func increaseHeight() -> Double {
        growUp = height + 0.1
        return growUp
    }
    //divide your weight by the square of your height
    mutating func calculateBodyMassIndex() -> Double {
        bodyMassIndex = weight / height.squareRoot()
        return bodyMassIndex
    }
    
}

var person1 = Person(name: "Daniel", age: 29, height: 6, weight: 240, greeting: "", birthday: 0, growUp: 0, bodyMassIndex: 0)
print(person1.calculateBodyMassIndex())
print(person1.introduceYourSelf())
print(person1.increaseAge())
print(person1.increaseHeight())

var person2 = Person(name: "Jeff", age: 23, height: 5.8, weight: 220, greeting: "", birthday: 0, growUp: 0, bodyMassIndex: 0)
print(person2.calculateBodyMassIndex())
print(person2.introduceYourSelf())
print(person2.increaseAge())
print(person2.increaseHeight())
