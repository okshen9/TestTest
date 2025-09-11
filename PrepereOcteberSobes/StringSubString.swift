//
//  StringSubString.swift
//  19aug - ConsolProject
//
//  Created by artem on 22.10.25.
//

import Foundation

func sobes() {
    var queue = DispatchQueue(label: "first", qos: .utility)
//    queue.setSpecific(key: <#T##DispatchSpecificKey<Sendable>#>, value: <#T##Sendable?#>)
    let firstString: Substring = "Hello"
    
    var secondSubString = firstString[firstString.index(firstString.startIndex, offsetBy: 3)...]
    print(firstString)
    print(secondSubString)
    secondSubString.insert(contentsOf: "X", at: secondSubString.endIndex)
//    secondSubString[firstString.startIndex] = "X"
    print(firstString)
    print(secondSubString)
    
}

func sobes2() {
    let concurrent = DispatchQueue(label: "MyQueue")
    let group = DispatchGroup()
    
    
    for i in 0...9 {
        
        print ("\(i).1", terminator: " ")
        concurrent.async {
            Thread.sleep(forTimeInterval: 0.1)
            print ("\(i).2", terminator: " ")
        }
        Thread.sleep(forTimeInterval: 0.9)
        print ("\(i).3", terminator: " ")
        print("===")
    }
}


func sobes4() {
    print("1")
    DispatchQueue.main.async {
        print ("2")
        DispatchQueue.main.async {
            Thread.sleep(forTimeInterval: 2)
            print ("3")
            print ("4")
        }
        print ("5")
        DispatchQueue.global().sync {
            print ("6", Thread.isMainThread)
            DispatchQueue.main.async {
                print ("7" )
                print ("8")
            }
        }
    }
    print ("9")
    DispatchQueue.main.async {
        print ("10"
        )
        print ("11")
    }
}

func sobes5() {
    DispatchQueue.global(qos: .userInitiated).async {
        let queue = DispatchQueue.global()
        let item = DispatchWorkItem(flags: .detached) {
            Thread.sleep(forTimeInterval: 3.5)
            print("sobes5")
        }
        item.notify(queue: .main, execute: {
            print("final")
        })
        print("start")
//        item.perform()
        print("end")
        queue.async(execute: item)
        queue.async(execute: item)
        print("final0")
        item.wait()
        print("final1")
    }
    
    
}

func sobes7() {
    let dfd = [[434], [3434, 3443]]
    print(dfd.flatMap({$0}))
    
    dfd.flatMap({$0})
}

enum ff {
    case ddd
}



