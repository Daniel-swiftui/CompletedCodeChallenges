//  🏔️ MTECH Code Challenge SF15: "Alternating 1s and 0s"
//  Concept: Use for loops to produce strings or collections

//  Instructions:
    //  Create a function called 'stringy' that takes a size and returns a string of alternating '1s' and '0s' that is that size.
    //  The string should start with a 1.

//  Restrictions:
    //  The size will always be positive and will only use whole numbers.

//  Examples:
    //  Input: 6
    //  Output: "101010".

    //  Input: 4
    //  Output: "1010".

    //  Input 11:
    //  Output: "10101010101".

//  ⌺ Black Diamond Challenge:
    //  Add a second parameter that takes a bool. If true, start the string with a 1; if false, start it with a 0.
    //  Alternate from there as expected, i.e. "01010"

import Foundation

func stringy(size: Int, character1: Character, character2: Character, startString: Bool) -> String {
    guard size > 0 else {
        return "please input a positive number"
    }
    let pattern = startString ? "\(character1)\(character2)" : "\(character2)\(character1)"
        let repeatingPattern = String(repeating: pattern, count: (size + 1) / 2)
        return String(repeatingPattern.prefix(size))
        
}

let x = stringy(size: 7, character1: "1", character2: "0", startString: true)
print(x)
