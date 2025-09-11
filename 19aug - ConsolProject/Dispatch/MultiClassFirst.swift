//
//  MultiClassFirst.swift
//  19aug - ConsolProject
//
//  Created by artem on 26.09.25.
//

import Foundation

// MARK: - DescriptionClass Protocol
protocol DescriptionProtocol {
    func printName()
}

extension DescriptionProtocol {
    func printName() {
        print("DescriptionClass Protocol")
    }
}

// ===== Protocol 2

private protocol DescriptionProtocol2 {
    func printName()
}

private extension DescriptionProtocol2 {
    func printName() {
        print("DescriptionClass Protocol 2")
    }
}

// MARK: - ZeroClass
class ZeroClass: DescriptionProtocol { }

// MARK: - FirstClass
class FirstClass: ZeroClass {
    func printName() {
        print("First2 Class")
    }
}

extension FirstClass {
//    func printName() {
//        print("First2 Class")
//    }
}

// MARK: - SecondClass
class SecondClass: ZeroClass {
    func printName() {
        print("Second Class")
    }
}

// MARK: - ThreesClass
class ThreesClass: SecondClass { }

// MARK: - FotrthClass
class FotrthClass {
    func printName() {
        print("fotrthClass")
    }
}

extension FotrthClass {
//    func printName() {
//        print("fotrthClass")
//    }
}

// MARK: - FifthClass
class FifthClass: DescriptionProtocol {
    func printName() {
        print("FifthClass")
    }
}

// MARK: - SixthClass
class SixthClass: DescriptionProtocol {
//    override func printName() {
//        print("SixthClass")
//    }
}

//extension SixthClass: DescriptionProtocol {
//    func printName() {
//        print("SixthClass")
//    }
//}

struct ZeroOneStruct: DescriptionProtocol {
    
}

struct ZeroTwoStruct: DescriptionProtocol {
    
}

struct ZeroThreeStruct: DescriptionProtocol {
    func printName() {
        print("ZeroThreeStruct")
    }
}

//==========================================

protocol ZeroZeroZeroProtocol {
    
}

extension ZeroZeroZeroProtocol {
//    func printName() {
//        print("ZeroZeroZeroProtocol")
//    }
}

protocol ZeroZeroOneProtocol: ZeroZeroZeroProtocol {
//    func printName()
    
    static func staticFunc()
}

extension ZeroZeroOneProtocol {
    func printName() {
        print("ZeroZeroOneProtocol")
    }
    
    static func staticFunc() {
        print("static ZeroZeroOneProtocol")
    }
}

protocol ZeroZeroTwoProtocol: ZeroZeroOneProtocol {
//    func printName()
}

extension ZeroZeroTwoProtocol {
    func printName() {
        print("ZeroZeroTwoProtocol")
    }
}

class ZeroZeroOneClass: ZeroZeroTwoProtocol {
//    func printName() {
//        print("ZeroZeroClass")
//    }
    
//    class func staticFunc() {
//        print("static ZeroZeroOneClass")
//    }
}


extension ZeroZeroOneClass {

}

//class ZeroZeroTwoClass: ZeroZeroOneClass {
////    func printName() {
////        print("ZeroZeroClass")
////    }
//
//    override class func staticFunc() {
//        print("static ZeroZeroOneClass")
//    }
//}

protocol ZeroZProtocol { /*func printName()*/ }
extension ZeroZProtocol { func printName() { print("ZeroZProtocol") } }

protocol ZeroAProtocol: ZeroZProtocol { }
extension ZeroAProtocol { func printName() { print("ZeroAProtocol") } }

protocol ZeroBProtocol: ZeroZProtocol { }
extension ZeroBProtocol { func printName() { print("ZeroBProtocol") } }

protocol ZeroCProtocol: ZeroZProtocol { }
extension ZeroCProtocol { func printName() { print("ZeroCProtocol") } }

protocol MergeProtocol: ZeroAProtocol, ZeroBProtocol, ZeroCProtocol {}
//extension MergeProtocol { func printName() { print("MergeProtocol") } }

class ZeroMainClass: ZeroZProtocol {
//    func printName() { print("ZeroMainClass") }
}

extension ZeroMainClass {
    func printName() { print("ZeroMainClassExtension") }
}

class ZeroAClass: ZeroMainClass {
//    override func printName() { print("ZeroAClass") }
}
class ZeroBClass: MergeProtocol {}
class ZeroCClass: ZeroCProtocol {}



extension ZeroAClass {
//    func printName() { print("ZeroAClassExtension") }
}

//class ZeroMergeClass: MergeProtocol {}

func startProtocolMultiClass(chart: String) {
    var zeroClass: ZeroZProtocol
    switch chart {
    case "A": zeroClass = ZeroAClass()
    case "B": zeroClass = ZeroBClass()
    case "C": zeroClass = ZeroCClass()
    default:
        print("ANY CLASS")
        return
    }
    zeroClass.printName()
}


func startClassMultiClass() {
    let zeroZeroOne = ZeroAClass()

    
    print("001: ", terminator: "")
//    startProtocolMultiClass(chart: "A")
    
    zeroZeroOne.printName()
//    zeroZeroOne.printName()
//    type(of: zeroZeroOne)
//        .staticFunc()
    
    
    
    
    
//    let zeroClass: DescriptionProtocol = ZeroClass()
//    let fisrtClass: DescriptionProtocol = FirstClass()
//    let secondClass: DescriptionProtocol = SecondClass()
//    let threesClass: DescriptionProtocol = ThreesClass()
//    let forthClass = FotrthClass()
//    let fifthClass: DescriptionProtocol = FifthClass()
//    let sixthClass = SixthClass()
//    let zeroOne = ZeroOneStruct()
//    let zeroTwo: DescriptionProtocol = ZeroTwoStruct()
//    let zeroThree: DescriptionProtocol = ZeroThreeStruct()
    
    

    
//    sixthClass.printName()
//    
//    print("0: ", terminator: "")
//    zeroClass.printName()
//    
//    print("1: ", terminator: "")
//    fisrtClass.printName()
//    
//    print("2: ", terminator: "")
//    secondClass.printName()
//    
//    print("3: ", terminator: "")
//    threesClass.printName()
//    
//    print("4: ", terminator: "")
//    forthClass.printName()
//    
//    print("5: ", terminator: "")
//    fifthClass.printName()
//    
//    print("6: ", terminator: "")
//    sixthClass.printName()
//    
//    print("01: ", terminator: "")
//    zeroOne.printName()
//    
//    print("02: ", terminator: "")
//    zeroTwo.printName()
//    
//    print("03: ", terminator: "")
//    zeroThree.printName()
    
    

}
