//
//  FirtsExmple.swift
//  19aug - ConsolProject
//
//  Created by artem on 28.01.26.
//

import Foundation

enum YandexPreviewSobes {
    static func startFirtsExmple() {
//        let first = UserSettings(false)
//        let second = UserSettings(true)
//        
//        first.swap(other: second)
//        
//        print("first \(first.getFeature)")
//        print("second \(second.getFeature)")
        
        
        
        startGPT()
        
        
        
        
        
    }
}

class UserSettings {
    private var isfeatureEnabled: Bool
    private let lock = NSLock()
    
    init(_ isfeatureEnabled: Bool) {
        self.isfeatureEnabled = isfeatureEnabled
    }
    
    var getFeature: Bool {
        lock.lock()
        defer { lock.unlock()}
        return self.isfeatureEnabled
    }
    
    func setIsFeature(_ isfeatureEnabled: Bool) {
        lock.lock()
        defer { lock.unlock()}
        self.isfeatureEnabled = isfeatureEnabled
    }
    
    func swap (other: UserSettings) {
        lock.lock()
        defer { lock.unlock()}
        let temp = other.getFeature
        other.setIsFeature(isfeatureEnabled)
        isfeatureEnabled = temp
    }
}


func startGPT() {
//    twoConcar()
//    treeConcar()
    fouthConcar()
}


final class CounterRace {
    private let lock = NSLock()
    var x: Int = 0
//    var x: Int = 0 {
//        get {
//            lock.lock()
//            defer { lock.unlock()}
//            return self.x
//        }
//        set {
//            lock.lock()
//            defer { lock.unlock()}
//            self.x = newValue
//        }
//    }
}

func firstConcar() {
    let counterRace = CounterRace()
//    let queue = DispatchQueue.global()
    let queue = DispatchQueue(label: "one", attributes: .concurrent)

    let group = DispatchGroup()
    let lock = NSLock()
    for _ in 0..<50_000 {
        group.enter()
        queue.async(flags: .barrier) {
            counterRace.x += 1 // data race
            group.leave()
        }
    }
    
    group.notify(queue: .main) {
        print("Expected 50000, got", counterRace.x)
    }
}


func twoConcar() {
    let lockA = NSLock()
    let lockB = NSLock()
    let q = DispatchQueue.global(qos: .userInitiated)

    q.async {
      lockA.lock()
      print("T1: got A1")
      Thread.sleep(forTimeInterval: 0.1)   // увеличиваем шанс пересечения
      print("T1: trying B1")
      lockB.lock()                         // ← будет ждать, если B уже взят
      print("T1: got B1")                   // ← почти никогда не будет
      lockB.unlock()
      lockA.unlock()
    }

    q.async {
      lockB.lock()
      print("T2: got B2")
      Thread.sleep(forTimeInterval: 0.1)
      print("T2: trying A2")
      lockA.lock()                         // ← будет ждать, если A уже взят
      print("T2: got A2")                   // ← почти никогда не будет
      lockA.unlock()
      lockB.unlock()
    }
}


func treeConcar() {
    let q1 = DispatchQueue(label: "q1")
    let q2 = DispatchQueue(label: "q2")
    let q = DispatchQueue.global()

    q.async {
      q1.sync {
        print("T1: inside q1")
        Thread.sleep(forTimeInterval: 0.1)
        q2.sync {
          print("T1: inside q2") // не будет
        }
      }
    }

    q.async {
      q2.sync {
        print("T2: inside q2")
        Thread.sleep(forTimeInterval: 0.1)
        q1.sync {
          print("T2: inside q1") // не будет
        }
      }
    }
}

func fouthConcar() {
    final class BlockingQueue<T: Equatable> {
      private var buf: [T]
      private let lock = NSCondition()
        
        init(_ buf: [T]) {
            self.buf = buf
        }

      func put(_ x: T) {
        lock.lock()
        buf.append(x)
        lock.signal()
        lock.unlock()
      }

      func take() -> T {
        lock.lock()
        while buf.isEmpty { lock.wait() }  // ждём сигнал
        let x = buf.removeFirst()
        lock.unlock()
        return x
      }
    }
    print("start oject")
    let oject = BlockingQueue([Int]())
    print(oject.take())
    oject.put(3)
    print("end oject")
    
//    await let e = sdf().sfdsf
}


actor sdf {
    var sfdsf: Int = 0
}
