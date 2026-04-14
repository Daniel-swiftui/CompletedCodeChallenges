//  🏔️ MTECH Code Challenge SF23: "Grade Calculator"
//  Concept: Practice using switch statements to process data into a different representation

//  Instructions:
    //  Complete the function so that it finds the average of the three scores passed to it and returns the letter value associated with that grade.

    //  Numerical Score     Letter Grade
    //  90 <= score <= 100      'A'
    //  80 <= score <  90       'B'
    //  70 <= score <  80       'C'
    //  60 <= score <  70       'D'
    //  0  <= score <  60       'F'
    
//  Notes:
    //  Tested values are all between 0 and 100. Theres is no need to check for negative values or values greater than 100.

//  Examples:
    //  Input: 100, 90, 80
    //  Math: (100 + 90 + 80) / 3 = 90
    //  Output: A

//  ⌺ Black Diamond Challenge:
    //  Add a "+" for scores ending in 7 or higher, and "-" for scores ending in 2 or lower. Do not output an A+, F+, or F-.

import Foundation

func getGrade(_ s1: Int, _ s2: Int, _ s3: Int) -> String {
  // Code here
//    let score = (s1 + s2 + s3) / 3
//    
//    if score >= 90 && score <= 100 {
//        print("A")
//    }
//    if score >= 80 && score < 90 {
//        print("B")
//    }
//    if score >= 70 && score < 80 {
//        print("C")
//    }
//    if score >= 60 && score < 70 {
//        print("D")
//    }
//    if score >= 0 && score < 60 {
//        print("F")
//    }
//    
//  return String(score)
    
    let averageScore = (s1 + s2 + s3) / 3
    
    switch averageScore {
    case 90...100:
        print("A")
    case 80..<90:
        print("B")
    case 70..<80:
        print("C")
    case 60..<70:
        print("D")
    case 0..<60:
        print("F")
    default:
        print("Bad")
        
    }
    
    return String(averageScore)
}

getGrade(100, 90, 80)
getGrade(80, 70, 60)
getGrade(80, 95, 75)



