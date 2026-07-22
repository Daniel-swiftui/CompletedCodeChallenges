//  🏔️ MTECH Code Challenge SD15: "Linked Lists"
//  Concept: Learn about a specialized data structure; build understanding of the systems underlying standard code structures

//  Instructions:
    //  Today's code challenge will take the form of a mini-lesson led by your instructor. Follow along in the space below.

//  Notes:
    //  If you were not present for the in class demonstration, follow along with the demonstration here: 🔗https://swiftbyshanks.medium.com/stack-and-queue-implementation-with-linkedlist-in-swift-b16c69e1e0dc

import Foundation

final class Node<Value> {
    var value: Value
    var next: Node?
    
    init(value: Value, next: Node? = nil) {
        self.value = value
        self.next = next
    }
}

struct LinkedListed<Value> {
    private var head: Node<Value>?
    private var tail: Node<Value>?
    var first: Value? { head?.value }
    
    var isEmpty: Bool {
        head == nil
    }
    
    mutating func push(_ value: Value) {
        head = Node(value: value, next: head)
        
        if tail == nil {
            tail = head
        }
    }
    
    
}

var list = LinkedListed<Int>()
list.push(1)
list.push(2)
list.push(3)
list.first
