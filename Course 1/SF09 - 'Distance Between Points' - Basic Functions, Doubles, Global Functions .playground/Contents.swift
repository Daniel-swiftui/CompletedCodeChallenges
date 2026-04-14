//  🏔️ MTECH Code Challenge SF09: "Distance Between Points"
//  Concept: Practice converting mathematical formulae into Swift functions and working with doubles.

//  Instructions:
    //  Create a function that finds the distance between two points on an x,y plane.
    //  The function will take in 4 paramaters as doubles (x1,y1,x2,y2)
    //  It will return the distance as a double
    //  Most likely you do not know the formula for finding the distance between two points. Google it.

//  ⌺ Black Diamond Challenge:
    //  Create a struct called "Point" that holds the x and y values of each point, then use instances of Point to calculate the distance.

import Foundation

struct Point1 {
    var x1: Double
    var y1: Double
    var x2: Double
    var y2: Double
    
    init(x1: Double, y1: Double, x2: Double, y2: Double) {
        self.x1 = x1
        self.y1 = y1
        self.x2 = x2
        self.y2 = y2
    }
    
    func findDistance() -> Double {
        var distance = (((x2 - x1) * (x2 - x1)) + ((y2 - y1) * (y2 - y1))).squareRoot()
        return distance
    }
    
}

var distanceXY = Point1(x1: 1, y1: 2, x2: 4, y2: 6)
print(distanceXY.findDistance())

struct Point {
    let x: Double
    let y: Double
}

func findDistance(point1: Point, point2: Point) -> Double {
    var distance = (((point2.x - point1.x) * (point2.x - point1.x)) + ((point2.y - point1.y) * (point2.y - point1.y))).squareRoot()
    return distance
}
print(findDistance(point1: .init(x: 1, y: 2), point2: Point(x: 4, y: 6)))

