//  🏔️ MTECH Code Challenge SF07: "Persons and Students"
//  Concept: Practice creating classes, using inheritance to create subclasses, and creating initializers

//  Instructions:
    //  Under each step below, write the required code.

import Foundation

//  1) Create a Person class
    //  Include a name, age, weight, and favoriteColor properties


//  2) Create a Student class
    //  This class inherits from Person.
    //  A student also has a currentClass, a grade, and a gpa property


//  ⌺ Black Diamond Challenge:
    //  Create a third class called Teacher.
    //  Include a reasonable set of properties.
    //  Write a function that can take either a student or a teacher and print their age.




class Person {
    var name: String
    var age: Int
    var weight: Double
    var favoriteColor: String
    
    init(name: String, age: Int, weight: Double, favoriteColor: String) {
        self.name = name
        self.age = age
        self.weight = weight
        self.favoriteColor = favoriteColor
    }
}

class Student: Person {
    var currentClass: String
    var grade: Int
    var gpa: Double
    
    
    init(currentClass: String, grade: Int, gpa: Double, name: String, age: Int, weight: Double, favoriteColor: String) {
        self.currentClass = currentClass
        self.grade = grade
        self.gpa = gpa
        super .init(name: name, age: age, weight: weight, favoriteColor: favoriteColor)
    }
}

class Teacher: Person {
    var classSubject: String
    var numberOfStudents: Int
    
    init(classSubject: String, numberOfStudents: Int, name: String, age: Int, weight: Double, favoriteColor: String) {
        self.classSubject = classSubject
        self.numberOfStudents = numberOfStudents
        super .init(name: name, age: age, weight: weight, favoriteColor: favoriteColor)
    }
}

let teacher = Teacher(classSubject: "math", numberOfStudents: 28, name: "Jeff", age: 56, weight: 230, favoriteColor: "red")
let student = Student(currentClass: "math", grade: 12, gpa: 4.0, name: "Daniel", age: 29, weight: 240, favoriteColor: "Black")


func findAge() {
    if student.name == "Daniel" {
        print(student.age)
    }
    if teacher.name == "Jeff" {
        print(teacher.age)
    }
}

teacher.name = "Jeff"
student.name = "Daniel"
findAge()

