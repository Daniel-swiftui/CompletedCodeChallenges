//  🏔️ MTECH Code Challenge ND04: "Binary to Decimal"
//  Concept: Practice moving between different representations of the same data

//  Instructions:
    //  Create a function that takes a String as input and returns an Int.
    //  The input string will be a binary number. Return it as a base 10 number.

    //  Helpful Link: 🔗https://www.cuemath.com/numbers/binary-to-decimal/

//  Examples:
    //  Input: 10010001
    //  Output: 145

//  ⌺ Black Diamond Challenge:
    //  Create another function that converts an Int to binary representation in a String.
    //  Add your functions as extensions of String and Int, respectively, so they can be called directly on any String or Int. You will need to also add input validation so you can be certain that a String is in binary format when the user tries to convert it; return nil if the input is invalid.

import Foundation

func translateToBinary(input: String) -> Int {
    var result = 0
    let digits = Array(input.reversed())
    
    for (index, char) in digits.enumerated() {
        if char == "1" {
            result += Int(pow(2.0, Double(index)))
        }
    }
    return result
}

print(translateToBinary(input: "110100100"))
print(translateToBinary(input: "1000101"))


