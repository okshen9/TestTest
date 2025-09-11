//
//  Habr2017.swift
//  19aug - ConsolProject
//
//  Created by artem on 05.09.25.
//

import Foundation


private let serialQueue1 = DispatchQueue(label: "Serial queue", qos: .userInteractive)
private let serialQueue2 = DispatchQueue(label: "Serial queue", qos: .utility)

private let userInteractiveQueue = DispatchQueue.global(qos: .userInteractive)
private let utilityQueue = DispatchQueue.global(qos: .utility)
nonisolated(unsafe) private var value = "😇"

func task(_ symbol: String) {
    for i in 1...10 {
        print("\(symbol) \(i) приоритет = \(qos_class_self().rawValue)")
    }
}

func taskHigh(_ symbol: String) {
    for i in 1...10 {
        print("\(symbol) \(i) High приоритет = \(qos_class_self().rawValue)")
    }
}

func habr1() {
    serialQueue1.async {
        task("🙈")
    }
    
    serialQueue2.async {
        task("😂")
    }
//    serialQueue2.async(execute: <#T##DispatchWorkItem#>)
}
