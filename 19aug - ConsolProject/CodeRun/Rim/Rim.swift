//
//  Rim.swift
//  19aug - ConsolProject
//
//  Created by artem on 11.02.26.
//

import Foundation
func startBalance() {
    balance()
    
}


//func balance() {
//  let N_M = readLine()!.split(separator: " ").map {Int($0)! }
//  // отделов
//  let nOtdelov = N_M.first!
//  // бюджет
//  let allBalance = N_M.last!
//
//  var ozenka = [-1]
//  ozenka.append(contentsOf: readLine()!.split(separator: " ").compactMap { Int($0) })
//  var parents = [-1]
//  parents.append(contentsOf: readLine()!.split(separator: " ").compactMap { Int($0) })
//  var balanceList = [allBalance]
//    balanceList.append(contentsOf: [Int].init(repeating: 0, count: nOtdelov))
//
//    var graphList: [Int: [Int]] = [:]
//
//  for (index, parant) in parents.enumerated() {
//    guard parant != -1 else { continue }
//    if graphList[parant] == nil {
//      graphList[parant] = []
//    }
//    graphList[parant]!.append(index)
//  }
//
//  var stackDFS = [0]
//  var currentBalance = allBalance
//
//  while let currentNude = stackDFS.popLast() {
//    if let childesIndex = graphList[currentNude] {
//      stackDFS.append(contentsOf: childesIndex.reversed())
//      let childesBalance = getBalance(
//        ozenkaChildes: childesIndex.map { UInt64(ozenka[$0]) },
//        allBalance: balanceList[currentNude]
//      )
//      for index in 0..<childesIndex.count {
//        balanceList[childesIndex[index]] = childesBalance[index]
//      }
//    }
//  }
//
//    for balance in balanceList.dropFirst() {
//        print(balance, terminator: " ")
//    }
//}

func getBalance2(ozenkaChildes: [Int], allBalance: Int) -> [Int] {
  guard ozenkaChildes.count > 0, let minOzenka = ozenkaChildes.min() else { return [] }
  
  var coafList = [Double]()
  var sumCoaf: Double = 0.0
  for currentOzenka in ozenkaChildes {
    let oneCoaf = Double(currentOzenka) / Double(minOzenka)
    sumCoaf += oneCoaf
    coafList.append(oneCoaf)
  }
  let minBalance = Double(allBalance) / sumCoaf

  var balasList = [Int]()
  for currentCoaf in coafList {
    balasList.append(Int(minBalance * currentCoaf))
  }
  return balasList
}



func balance() {
    let nm = readLine()!.split(separator: " ").map { Int($0)! }
    let n = nm[0]
    let m = UInt64(nm[1])

    var a: [UInt64] = [0] // a[0] фиктивный
    a.append(contentsOf: readLine()!.split(separator: " ").map { UInt64($0)! })

    var parent: [Int] = [-1] // parent[0] фиктивный
    parent.append(contentsOf: readLine()!.split(separator: " ").map { Int($0)! })

    var balanceList = Array(repeating: UInt64(0), count: n + 1)
    balanceList[0] = m

    var graphList: [Int: [Int]] = [:]
    graphList.reserveCapacity(n)

    for i in 1...n {
        let p = parent[i]
        graphList[p, default: []].append(i)
    }

    var stack: [Int] = [0]

    while let v = stack.popLast() {
        guard let children = graphList[v], !children.isEmpty else { continue }

        // сумма оценок детей
        var sumA: UInt64 = 0
        for c in children { sumA += a[c] }

        // раздаём детям
        let M = balanceList[v]
        for c in children {
            balanceList[c] = mulDivFloor(M, a[c], sumA)
        }

        // DFS дальше
        stack.append(contentsOf: children.reversed())
    }

    // печать только 1..n
    for i in 1...n {
        print(balanceList[i], terminator: i == n ? "\n" : " ")
    }
}

@inline(__always)
func mulDivFloor(_ m: UInt64, _ a: UInt64, _ s: UInt64) -> UInt64 {
    let prod = m.multipliedFullWidth(by: a)      // (high: UInt64, low: UInt64)
    return s.dividingFullWidth(prod).quotient    // floor((m*a)/s)
}

//balance()
