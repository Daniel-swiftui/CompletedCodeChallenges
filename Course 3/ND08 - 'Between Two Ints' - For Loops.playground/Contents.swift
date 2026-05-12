//  🏔️ MTECH Code Challenge ND08: "Between Two Ints" 2️⃣↔️🔟
//  Concept: Practice using for loops to generate a dataset with custom parameters

//  Instructions:
//  Create a function that takes two Integers, a and b, as input, and returns an array of Ints.
//  The function should return an array of all integers from a to b, inclusive.

//  Notes:
//  If a is greater than b, list all integers from b to a.

//  Examples:
//  Input: 2, 10
//  Output: [2, 3, 4, 5, 6, 7, 8, 9, 10]

//  ⌺ Black Diamond Challenge:
//  Add a third parameter, c. Only return integers in the array that are divisible by c.
//  Input: 2, 10, 3
//  Output: [3, 6, 9]

import Foundation

func fillInTheBlank(a: Int, b: Int) -> [Int] {
    let lower = min(a, b)
    let upper = max(a, b)
    var result: [Int] = []
    
    for a in lower...upper {
        result.append(a)
        
    }
    return [Int](lower...upper)
}
print(fillInTheBlank(a: 10, b: 3))
print(fillInTheBlank(a: 1, b: 10))

func fillInMultiples(a: Int, b: Int, c: Int) -> [Int] {
    var result: [Int] = []
    if a < b {
        for a in a...b {
            if a.isMultiple(of: c){
                result.append(a)
            }
        }
    } else {
        for b in b...a {
            if b.isMultiple(of: c) {
                result.append(b)
            }
        }
    }
    
    return result
}

print(fillInMultiples(a: 2, b: 30, c: 6))
