//
//  GCSFirstTest.swift
//  19aug - ConsolProject
//
//  Created by artem on 02.09.25.
//

import Foundation
import Dispatch

class MyObj {
    init(_ name: String) {
        self.name = name
    }
    let name: String
}

func testQueue() {
    

    let queue = DispatchQueue(label: "test.concurrent", attributes: .concurrent)
    
    queue.async {
        print("A")
        queue.async(flags: .barrier) {  // барьерная задача
            print("B")
        }
        print("C")
    }
    queue.async {
        for i in 1...3 {
            queue.async {
                print("Task \(i) start")
                Thread.sleep(forTimeInterval: 0.2) // имитация работы
                print("Task \(i) end")
            }
        }
        
        queue.async(flags: .barrier) {
            print("=== Barrier start ===")
            Thread.sleep(forTimeInterval: 0.5) // критическая секция
            print("=== Barrier end ===")
        }
        
        for i in 4...6 {
            queue.async {
                print("Task \(i) start")
                Thread.sleep(forTimeInterval: 0.2)
                print("Task \(i) end")
            }
        }
        print("Main done")
    }

    
    
    
//    let serQueue1 = DispatchQueue(label: "Queue1 Serial")
//    let serQueue2 = DispatchQueue(label: "Queue2 Serial", attributes: .initiallyInactive)
    
//    let conQueue1 = DispatchQueue(label: "conQueue1 concurent", attributes: .concurrent)
////    let conQueue2 = DispatchQueue(label: "conQueue2 concurent", attributes: [.concurrent, .initiallyInactive])
//    
//    let parentQ = DispatchQueue(label: "ParentQ", target: conQueue1)
//    
//    
//    
//    for i in 0...2 {
//        conQueue1.async {
//            print("\(i) serQueue1 async: \(conQueue1)")
//        }
//    }
//    
//    for i in 0...2 {
//        parentQ.asyncAfter(deadline: .now() + 0.5, execute: {
//            print("tet")
//        })
//        parentQ.async {
//            print("+\(i) parentQ async: \(conQueue1)")
//        }
//    }
//
//    print("MAIN end cicle")
//    
//    conQueue1.async {
//        print("serQueue2 async: \(conQueue1.label)")
//    }
//    
//    parentQ.async(execute: {
//        print("+parentQ: \(parentQ)")
//    })
//    serQueue2.activate()
//    conQueue2.activate()
}
