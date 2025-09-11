//
//  NewGCD_GPT.swift
//  19aug - ConsolProject
//
//  Created by artem on 19.09.25.
//

import Foundation

func gcdGpt() -> Int {
    
    let myArray = Array(0...30)
    
    let limitQ = DispatchQueue(label: "limiter", attributes: .concurrent)
    let serialQ1 = DispatchQueue(label: "s1"/*, attributes: .concurrent*/, target: limitQ)
    let serialQ2 = DispatchQueue(label: "s2"/*, attributes: .concurrent*/, target: limitQ)
    
    
    let limitQ2 = DispatchQueue(label: "limiter", attributes: .concurrent)
    
    var test: String = String(repeating: "a", count: 100)
    print(test)
    
    limitQ2.async(flags: .barrier, execute: {
        test.withContiguousStorageIfAvailable { buffer in
            print("test1 buf:", buffer.baseAddress!) // UnsafePointer<UInt8>
        }
        guard var s = readLine() else {
            print("Error readline")
            return
        }
        s.withContiguousStorageIfAvailable { buffer in
            print("s buf:", buffer.baseAddress!) // UnsafePointer<UInt8>
        }
        test = s
        test.withContiguousStorageIfAvailable { buffer in
            print("test2 buf:", buffer.baseAddress!) // UnsafePointer<UInt8>
        }

//        print(Unmanaged.passUnretained(test as AnyObject))
//        print(Unmanaged.passUnretained(s as AnyObject))
    })
    
//    myArray.forEach { index in
//        limitQ2.async(flags: .barrier, execute: {
//            print("+ serialQ1 \(index) + \(test)")
//        })
//    }
    
//    myArray.forEach { index in
//        serialQ1.async {
//            print("+ serialQ1 \(index)")
//        }
//    }
//    
//    myArray.forEach { index in
//        serialQ2.async {
//            print("- serialQ2 \(index)")
//        }
//    }
    return 0
}
