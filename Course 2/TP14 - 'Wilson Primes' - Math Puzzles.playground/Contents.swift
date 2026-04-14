//  🏔️ MTECH Code Challenge TP14: "Wilson Primes"
//  Concept: Practice translating math concepts into Swift

//  Instructions:
    //  Wilson primes satisfy the following condition. Let P represent a prime number.
    //  ((P-1)! + 1) / P^2 = a whole number
    //  Your task is to create a function that returns true if the given number is a Wilson prime.

//  Examples:
    //  Input: 5 or 13 or 563
    //  Output: true

    //  Input: Any other number
    //  Output: False

//  ⌺ Black Diamond Challenge:
    //  There are three known Wilson primes. Create a function that outputs all three (by calculating them, not by hardcoding them as a literal).

import Foundation

func isWilsonPrime(number: Int) -> Bool {
    
    let numberSquared = number * number
    var factorial = 1
    
    for num in 1..<(number) {
        factorial = (factorial * num) % numberSquared
    }
    
    return (factorial + 1) % numberSquared == 0
}

isWilsonPrime(number: 563)

func findWilsonPrimes() -> [Int] {
    var list: [Int] = []
    
    for i in 2...600 {
        if isWilsonPrime(number: i) {
            list.append(i)
        }
    }
    return list
}



