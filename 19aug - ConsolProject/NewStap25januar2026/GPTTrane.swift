//
//  GPTTrane.swift
//  19aug - ConsolProject
//
//  Created by artem on 25.01.26.
//

import Foundation


func startGPTTraine() {
//    first()
//    two()
    dateRace()
}


func dateRace() {
    var x = 0
    let q = DispatchQueue(label: "qqq", attributes: .concurrent)

    for _ in 0..<10920 {
        q.async(flags: .barrier) {
            x += 1
        } // race
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1 ) {
//        q.async(flags: .barrier) {
        q.sync {
            print("x =", x)
        }
    }
}

func two() {
    let q = DispatchQueue(label: "q", attributes: .concurrent)
    log("one")
    q.async {
        log("1 - two")
        Thread.sleep(forTimeInterval: 1)
        log("1 - two2")
    }
    
    q.sync {
        log("2 - two")
        Thread.sleep(forTimeInterval: 1)
        log("2 - two2")
    }

    log("thirs")
}

func first() {
    Task {
      log("Task start")
        async let a: Void = {
            log("A")
            try? await Task.sleep(nanoseconds: .seconds(0.2))
        }()
        async let b: Void = {
            log("B")
            try? await Task.sleep(nanoseconds: .seconds(0.1))
        }()
      _ = await (a, b)
      log("Task end")
    }
}

func log(_ s: String) {
    print(s, Thread.current, Thread.isMainThread)
    
//    try await Task.sleep(for: .seconds(3))
}


//Duration
extension UInt64 {
    @inlinable public static func seconds(_ seconds: Double) -> UInt64 {
//        Duration.seconds(seconds).
        UInt64(seconds * 1_000_000_000)
    }
}


