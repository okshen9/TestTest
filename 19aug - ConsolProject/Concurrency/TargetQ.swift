//
//  TargetQ.swift
//  19aug - ConsolProject
//
//  Created by artem on 27.10.25.
//

import Foundation

func testTarget() {
    let queue = DispatchQueue(label: "testTarget")
    let queue2 = DispatchQueue(label: "testTarget2", attributes: .concurrent/*, target: queue*/)
    
    for i in 0...9 {
        queue2.async(execute: {
            Thread.sleep(forTimeInterval: 0.01)
            print(i)
        })
    }
    
    for i in 0...9 {
        queue2.async(execute: {
            Thread.sleep(forTimeInterval: 0.01)
            print("++ \(i)")
        })
    }
}
