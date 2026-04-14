//  🏔️ MTECH Code Challenge SF31: "Times Tables"
//  Concept: Practice using for loops and string interpolation

//  Instructions:
    //  Create a function that prints a multiplication table for any integer.
    //  The table should show its multiples from 1-10.

//  Notes:
    //  You can use "\n" in a string to insert a line break, the equivalent of hitting "return."

//  Examples:
    //  Input: 5
    //  Output:
        //  1 * 5 = 5
        //  2 * 5 = 10
        //  3 * 5 = 15
        //  4 * 5 = 20
        //  5 * 5 = 25
        //  6 * 5 = 30
        //  7 * 5 = 35
        //  8 * 5 = 40
        //  9 * 5 = 45
        //  10 * 5 = 50

//  ⌺ Black Diamond Challenge:
    //  Make another function with the same goal, but which accepts an array of integers as a parameter and prints the tables for each integer in the array.

import Foundation

func timesTable(_ number: Int) {
    for i in 1...10 {
        let result = number * i
        print("\(i) * \(number) = \(result)")
    }
}
//timesTable(5)

func timesTableArray(_ numbers: [Int]) {
    for i in 1...10 {
        let result = numbers.map{$0 * i}
        print("\(i) * \(numbers) = \(result)")
    }
}

//timesTableArray([1, 2, 3])
