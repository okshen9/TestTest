//
//  QueueDataType.swift
//  19aug - ConsolProject
//
//  Created by artem on 04.02.26.
//

import Foundation

//struct QueueDataType {
//    
//    struct NodeQueueDataType<ValueType: Comparable> {
//        var data: ValueType
//        var nextNode: NodeQueueDataType<ValueType>?
//        var beforeNode: NodeQueueDataType<ValueType>?
//    }
//}


struct Queue<T> {
    private var buffer: [T?]
    private var head = 0
    /// индекс на хвост, то есть следующий элемент после последнего
    private var tail = 0
    /// количество реальных элементов
    private(set) var count = 0

    init(capacity: Int = 16) {
        precondition(capacity > 0)
        buffer = Array(repeating: nil, count: capacity)
    }

    var isEmpty: Bool { count == 0 }

    /// Добавить элемент в конец очереди
    mutating func enqueue(_ element: T) {
        if count == buffer.count { grow() }
        buffer[tail] = element
        tail = (tail + 1) % buffer.count
        count += 1
    }

    /// Вытащить первый элемент из очереди
    mutating func dequeue() -> T? {
        guard count > 0 else { return nil }
        let element = buffer[head]
        buffer[head] = nil // важно, чтобы освобождать память для reference types
        head = (head + 1) % buffer.count
        count -= 1
        return element
    }

    /// Получить значение первого элемента
    func peek() -> T? {
        guard count > 0 else { return nil }
        return buffer[head]
    }

    /// Увеличение размера массива хранимых элементов
    private mutating func grow() {
        let newCapacity = buffer.count * 2
        var newBuffer = Array<T?>(repeating: nil, count: newCapacity)
        for i in 0..<count {
            newBuffer[i] = buffer[(head + i) % buffer.count]
        }
        buffer = newBuffer
        head = 0
        tail = count
    }
}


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
        guard let headElement = buffer[head], countElement > 0 else {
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
































