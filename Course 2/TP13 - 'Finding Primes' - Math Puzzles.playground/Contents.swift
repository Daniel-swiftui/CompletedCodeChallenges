//  🏔️ MTECH Code Challenge TP13: "Finding Primes"
//  Concept: Solve common math problems in Swift

//  Instructions:
    //  Create a function that checks to see if a given Int is a prime number. Return true if it is. Return false if it is not.

//  Examples:
    //  Input: 7
    //  Output: True

    //  Input: 12
    //  Output: False

//  ⌺ Black Diamond Challenge:
    //  Create a function that generates a list of prime numbers up to a given Int.
    //  The function should return an array of Ints containing all the prime numbers up to and including the given number.

import Foundation

func isPrime(number: Int) -> Bool {
    if number <= 1 && number.isMultiple(of: 2) {
         return false
    }
    
    var num = 3
    while num * num <= number {
        if number.isMultiple(of: num ) {
            return false
        }
        num += 2
    }
    return true
}

isPrime(number: 7427466391)
isPrime(number: 2)
isPrime(number: 3)

