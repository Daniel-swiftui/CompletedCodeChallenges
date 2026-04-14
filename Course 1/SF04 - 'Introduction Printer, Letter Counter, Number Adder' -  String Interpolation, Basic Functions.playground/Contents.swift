//  🏔️ MTECH Code Challenge SF04: "Introduction Printer, Letter Counter, Number Adder"
//  Concept: Practice using string interpolation and basic functions

//  Instructions:
    //  Under each step below, write the required code.

import Foundation

//  1) Change the values below to your own name and age.
let name = "Daniel"
let age = 29

//  2) Print a string introducing the user using the "name" and "age" variables. Use string interpolation
print("My name is \(name) and I am \(age) years old.")

//  3) Create a function that takes in a word as a String. The function will return the number of letters in the string as an Int.
func letterCount(word: String) -> Int {
    return word.count
}
print(letterCount(word: "Daniel"))

//  4) Create a function that takes in two Ints. The function will return the two Ints added together.
func addNumbers(_ firstNumber : Int, to secondNumber : Int) -> Int{
    return(firstNumber + secondNumber)
}
print(addNumbers(2, to: 2))

//  ⌺ Black Diamond Challenge:
    //  Create a function that prints the results of each step all at once.
func printResults(){
    print("\(name) \(age)")
    print(letterCount(word: "Daniel"))
    print(addNumbers(2, to: 2))
}
printResults()
