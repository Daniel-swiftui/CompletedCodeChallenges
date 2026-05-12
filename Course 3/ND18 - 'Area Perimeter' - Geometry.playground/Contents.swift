//  🏔️ MTECH Code Challenge ND18: "Area Perimter"
//  Concept: Practice a simple math warmup

//  Instructions:
    //  You are given the length and width of a 4-sided polygon. The polygon can either be a rectangle or a square.
    //  If it is a square, return its area. If it is a rectangle, return its perimeter.

//  Examples:
    //  Input: 5, 5
    //  Logic: Square, area is length * width, so 5 * 5
    //  Output: 25

    //  Input: 10, 5
    //  Logic: Rectangle, perimeter is 2(length) + 2(width)
    //  Output: 30

//  ⌺ Black Diamond Challenge:
    //  Create a new function that takes three lengths for the three sides of a triangle. Calculate and return its perimeter and its area.

import Foundation

func areaPerimeter(length: Int, width: Int) -> Int {
    if length == width {
        return length * width
    } else {
        return 2 * (length + width)
    }
}

areaPerimeter(length: 5, width: 5)
areaPerimeter(length: 4, width: 5)

func areaPerimeterTriangle(side1: Double, side2: Double, side3: Double) -> (area: Double, perimeter: Double) {
    let perimeter = side1 + side2 + side3
    let semiPerimeter = perimeter / 2
    
    let area = sqrt(semiPerimeter * (semiPerimeter - side1) * (semiPerimeter - side2) * (semiPerimeter - side3))
    
    return (area: area, perimeter: perimeter)
}

areaPerimeterTriangle(side1: 4, side2: 5, side3: 6)
