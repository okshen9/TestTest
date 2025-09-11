//
//  BFSTest.swift
//  19aug - ConsolProject
//
//  Created by artem on 05.02.26.
//

func bfsStart() {
    
    struct QueueDataType2<ElementQueueType> {
        var countElement: Int = 0
        var isEmpty: Bool { countElement == 0 }
        
        private var buffer: [ElementQueueType?]
        private var head = 0
        private var tail = 0
        private var capacity: Int { self.buffer.count }
        
        init(_ capacity: Int = 16) {
            precondition(capacity > 0)
            buffer = Array(repeating: nil, count: capacity)
        }
        
        mutating func enqueue(_ value: ElementQueueType) {
            if countElement == capacity {
                self.growBuffer()
            }
            buffer[tail] = value
            tail = (tail + 1) % capacity
            countElement += 1
        }
        
        mutating func dequeue() -> ElementQueueType? {
            guard countElement > 0, let headElement = buffer[head] else {
                return nil
            }
            buffer[head] = nil
            head = (head + 1) % capacity
            countElement = countElement - 1
            return headElement
        }
        
        /// увеличить емкость буфера
        private mutating func growBuffer() {
            let newCapacity = capacity * 2
            var newBuffer = [ElementQueueType?](repeating: nil, count: newCapacity)
            for i in 0..<countElement {
                newBuffer[i] = buffer[(head + i) % capacity]
            }
            self.buffer = newBuffer
            head = 0
            tail = countElement
        }
    }
    
    
    func bfsGraph(listGraph: [[Int]], start: Int, end: Int) -> Int {
        var used = Set<Int>()
        var queueElement = QueueDataType2<Int>(listGraph.count)
        
        
        var distance: [Int: Int] = [:]
        distance[start] = 0
        
        if start == end { return 0 }
        
        used.insert(start)
        queueElement.enqueue(start)
        
        while !queueElement.isEmpty, let currentElement = queueElement.dequeue() {
            for currentChild in (listGraph[currentElement]) {
                if !used.contains(currentChild) {
                    used.insert(currentChild)
                    queueElement.enqueue(currentChild)
                    let distanceChilde = (distance[currentElement] ?? 0) + 1
                    distance[currentChild] = distanceChilde
                    
                    if currentChild == end {
                        return distanceChilde
                    }
                }
            }
        }
        return distance[end] ?? -1
    }
    
    
    
    let countNodeN = Int(readLine()!)!
    
    var graphList: [[Int]] = []
    
    for currentNode in 0..<countNodeN {
        let childsNode =
        readLine()!.split(separator: " ").map { (Int($0)! == 1) ? 1 : nil }
            .enumerated()
            .map { index, value in
                value != nil ? index : nil
            }
            .compactMap { $0 }
        graphList.append(childsNode)
    }
    let array = readLine()!.split(separator: " ").map { Int($0)! }
    let start = array[0]
    let end = array[1]
    
    print(bfsGraph(listGraph: graphList, start: start - 1, end: end - 1))
}
