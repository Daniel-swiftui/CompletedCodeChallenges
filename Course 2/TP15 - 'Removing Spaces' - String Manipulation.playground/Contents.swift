//  🏔️ MTECH Code Challenge TP15: "Removing Spaces"
//  Concept: Practice modifying strings

//  Instructions:
    //  Create a function that accepts a string as input and returns a different string.
    //  Remove the spaces from the input string, then return the resultant string.

//  Examples:
    //  Input: "Hello, world!"
    //  Output: "Hello,world!"

//  ⌺ Black Diamond Challenge:
    //  Make it so that spaces are not removed if they come after a period, exclamation point, or question mark.
    //  Create another function that can accept as input any string that has previously been returned and give you the original input string.

import Foundation

func removeSpaces(input: String) -> String {
    var spaceRemoval = String(input.replacingOccurrences(of: " ", with: ""))
    return spaceRemoval
}

removeSpaces(input: "Hello, world!")

func removeSpaces1(input: String) -> String {
    var result = ""
    var previousCharacter: Character? = nil
    
    for character in input {
        if character == " " {
        
            if previousCharacter == "." || previousCharacter == "?" || previousCharacter == "!" {
                result.append(character)
            }
        } else {
            result.append(character)
        }
        previousCharacter = character
    }
    
    return result
}
