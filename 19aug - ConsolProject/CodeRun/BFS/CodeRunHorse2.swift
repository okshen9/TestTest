//
//  CodeRun.swift
//  19aug - ConsolProject
//
//  Created by artem on 28.01.26.
//

import Foundation

func startMoveHorseCodeRun4() {
//    guard
//        let line = readLine(),
//        let firstArray: [String.SubSequence] = line.split(separator: " "),
//        let ddd: [Int] = firstArray.map { Int($0) }  else {
//        return
//    }
//    guard let nLine = readLine(),
//          let n = Int(nLine) else {
//        return
//    }
    
//    for i in 0..<3 {
//        print("Hello \(i)")
//    }
    
    let countNodeN = Int(readLine()!)!
        
    var graphList: [Int: [Int]] = [:]
        
    for currentNode in 0..<countNodeN {
        let childsNode =
          readLine()!.split(separator: " ").map { (Int($0)! == 1) ? 1 : nil }
          .enumerated()
          .map { index, value in
            value != nil ? index : nil
          }
          .compactMap { $0 }
          graphList[currentNode] = childsNode
    }
    let array = readLine()!.split(separator: " ").map { Int($0)! }
    let start = array[0]
    let end = array[1]
    
    print(bfsGraph(listGraph: graphList, start: start - 1, end: end - 1))

    
    
    
    /// Вершины нумеруются с ЕДЕНИЦЫ. start - 1 , end - 1
    
//    let countVertexN = Int(readLine()!)!
//    
//    var matrixData = [[Int]]()
//    
//    for _ in 0..<countVertexN {
//        matrixData.append(readLine()!.split(separator: " ").map { Int($0)! })
//    }
//    
//    
//
//    
//    
//    
//    let mn = readLine()!.split(separator: " ").map { Int($0)! }
//    
//    /// строки
//    let n_Y = mn[0]
//    /// столбцы
//    let m_X = mn[1]
    
    
    
    
    
    
//
//    Task {
//        let count1 = fundDPItaretive(x_M: m_X, y_N: n_Y)
//        print("fundDPItaretive: ", count1)
//    }
//    Task {
//        var cash: [[Int?]] = Array(repeating: Array(repeating: Optional<Int>.none, count: m_X + 2), count: n_Y + 2)
//        let count2 = findDP(x: m_X, y: n_Y, cash: &cash)
//        print("fundDPItaretive: ", count2)
//    }
    
//    let first = countWays(M_X: m_X, N_Y: n_Y)
//    let second = findCountStap2(M_X: m_X, N_Y: n_Y)
    
//    print(first)
//    print(second)
//    print(first == second ? "✅" : "❌")
    
}

private func findDP(x: Int, y: Int, cash: inout [[Int?]]) -> Int {
    if y < 1 || x < 1 {
        return 0
    }

    if x == 1, y == 1 {
        return 1
    }
    
    if let coutFromCash = cash[y][x] { return coutFromCash }
    
    var count: Int = findDP(x: x - 2, y: y - 1, cash: &cash)
    count += findDP(x: x - 1, y: y - 2, cash: &cash)
    
    cash[y][x] = count
    
    return count
}



/// - Parameters:
///  - x_M: столбцы по горизонтале
///  - y_N: строки по вертикале
private func fundDPItaretive(x_M: Int, y_N: Int) -> Int {
    var cash: [[Int]] = Array(repeating: Array(repeating: 0, count: x_M + 2), count: y_N + 2)
    cash[1][1] = 1
    if x_M < 2 || y_N < 2 { return cash[y_N][x_M] }
    for i in 2...y_N {
        for j in 2...x_M {
            cash[i][j] =
            ((i - 2 > 0 && j - 1 > 0) ? cash[i - 2][j - 1] : 0) +
            ((i - 1 > 0 && j - 2 > 0) ? cash[i - 1][j - 2] : 0)
        }
    }
    
    return cash[y_N][x_M]
}


//func countWays(searchedXM: Int, searchedYN: Int, M_X: Int, N_Y: Int) -> Int {
func countWays(M_X: Int, N_Y: Int) -> BigInt {
    var cash: [[BigInt]] = Array(repeating: Array(repeating: BigInt(0), count: M_X + 3), count: N_Y + 3)
    cash[1][1] = BigInt(1)
    
    for s in 2...(N_Y + M_X) {
        for iy in 1...N_Y {
            let jx = s - iy
            if jx < 1 || jx > M_X { continue }
            if jx == 1 && iy == 1 { continue }
            
            let a: BigInt = ((jx + 1 <= M_X && iy - 2 > 0) ? cash[iy - 2][jx + 1] : BigInt(0))
            let b: BigInt = ((jx - 1 > 0 && iy - 2 > 0) ? cash[iy - 2][jx - 1] : BigInt(0))
            let c: BigInt = ((jx - 2 > 0 && iy - 1 > 0) ? cash[iy - 1][jx - 2] : BigInt(0))
            let d: BigInt = ((jx - 2 > 0 && iy + 1 <= N_Y) ? cash[iy + 1][jx - 2] : BigInt(0))
            
            cash[iy][jx] = a + b + c + d
        }
    }
    return cash[N_Y][M_X]
}


struct BigInt: CustomStringConvertible {
    private static let base = 1_000_000_000
    private var a: [Int] = [0] // little-endian blocks

    init(_ v: Int = 0) {
        a = [v]
        normalize()
    }

    private mutating func normalize() {
        var carry = 0
        for i in 0..<a.count {
            var cur = a[i] + carry
            if cur >= BigInt.base {
                carry = cur / BigInt.base
                cur %= BigInt.base
            } else {
                carry = 0
            }
            a[i] = cur
        }
        while carry > 0 {
            a.append(carry % BigInt.base)
            carry /= BigInt.base
        }
        while a.count > 1 && a.last == 0 { a.removeLast() }
    }

    static func + (lhs: BigInt, rhs: BigInt) -> BigInt {
        var res = lhs
        let n = max(res.a.count, rhs.a.count)
        if res.a.count < n { res.a += Array(repeating: 0, count: n - res.a.count) }

        var carry = 0
        for i in 0..<n {
            let b = (i < rhs.a.count) ? rhs.a[i] : 0
            var cur = res.a[i] + b + carry
            if cur >= BigInt.base {
                cur -= BigInt.base
                carry = 1
            } else {
                carry = 0
            }
            res.a[i] = cur
        }
        if carry > 0 { res.a.append(carry) }
        return res
    }

    static func += (lhs: inout BigInt, rhs: BigInt) {
        lhs = lhs + rhs
    }

    var description: String {
        var parts = a.reversed().map(String.init)
        for i in 1..<parts.count {
            parts[i] = String(repeating: "0", count: max(0, 9 - parts[i].count)) + parts[i]
        }
        return parts.joined()
    }
}

func findCountStap2(M_X: Int, N_Y: Int) -> UInt128 {
    var cash: [[UInt128?]] = Array(repeating: Array(repeating: nil, count: M_X + 3), count: N_Y + 3)
    let count = countWaysStap(searchedXM: M_X, searchedYN: N_Y, M_X: M_X, N_Y: N_Y, cash: &cash)
    
    return count
}

func countWaysStap(searchedXM: Int, searchedYN: Int, M_X: Int, N_Y: Int, cash: inout [[UInt128?]]) -> UInt128 {
    if let cashval = cash[searchedYN][searchedXM] {
        return cashval
    }
    
    if searchedYN < 1 || searchedXM < 1 || searchedYN > N_Y || searchedXM > M_X {
        return 0
    }

    if searchedXM == 1, searchedYN == 1 {
        return 1
    }

    var countRoudOfStap: UInt128 = 0
    if searchedXM + 1 <= M_X && searchedYN - 2 > 0 {
        countRoudOfStap += countWaysStap(searchedXM: searchedXM + 1, searchedYN: searchedYN - 2, M_X: M_X, N_Y: N_Y, cash: &cash)
    }
    if searchedXM - 1 > 0 && searchedYN - 2 > 0 {
        countRoudOfStap += countWaysStap(searchedXM: searchedXM - 1, searchedYN: searchedYN - 2, M_X: M_X, N_Y: N_Y, cash: &cash)
    }
    if searchedXM - 2 > 0 && searchedYN - 1 > 0 {
        countRoudOfStap += countWaysStap(searchedXM: searchedXM - 2, searchedYN: searchedYN - 1, M_X: M_X, N_Y: N_Y, cash: &cash)
    }
    if searchedXM - 2 > 0 && searchedYN + 1 <= N_Y {
        countRoudOfStap += countWaysStap(searchedXM: searchedXM - 2, searchedYN: searchedYN + 1, M_X: M_X, N_Y: N_Y, cash: &cash)
    }
    
    cash[searchedYN][searchedXM] = countRoudOfStap
    return countRoudOfStap
}


//    ((searchedXM + 1 <= M_X && searchedYN - 2 > 0) ? countWaysStap(searchedXM: searchedXM + 1, searchedYN: searchedYN - 2, M_X: M_X, N_Y: N_Y, cash: &cash) : 0) +
//    ((searchedXM - 1 > 0 && searchedYN - 2 > 0) ? cash[searchedYN - 2][searchedXM - 1] : countWaysStap(searchedXM: searchedXM - 1, searchedYN: searchedYN - 2, M_X: M_X, N_Y: N_Y, cash: &cash)) +
//    ((searchedXM - 2 > 0 && searchedYN - 1 > 0) ? cash[searchedYN - 1][searchedXM - 2] : countWaysStap(searchedXM: searchedXM - 2, searchedYN: searchedYN - 1, M_X: M_X, N_Y: N_Y, cash: &cash)) +
//    ((searchedXM - 2 > 0 && searchedYN + 1 <= N_Y) ? cash[searchedYN + 1][searchedXM - 2] : countWaysStap(searchedXM: searchedXM - 2, searchedYN: searchedYN + 1, M_X: M_X, N_Y: N_Y, cash: &cash))

func sPrint(_ s: Int) -> String {
    if s < 10 { return "\(s)" }
    switch s {
    case 10: return "A"
    case 11: return "B"
    case 12: return "C"
    case 13: return "D"
    case 14: return "E"
    case 15: return "F"
    case 16: return "G"
    case 17: return "H"
    case 18: return "I"
    case 19: return "J"
    case 20: return "K"
    case 21: return "L"
    case 22: return "M"
    case 23: return "N"
    case 24: return "O"
    case 25: return "P"
    case 26: return "Q"
    case 27: return "R"
    case 28: return "S"
    case 29: return "T"
    case 30: return "U"
    case 31: return "V"
    case 32: return "W"
    case 33: return "X"
    case 34: return "Y"
    case 35: return "Z"
        
    default: return "❌"
    }
}



func bfsGraph(listGraph: [[Int]], start: Int, end: Int) {
//    readLine()!.split(separator: " ")
//        .map { Int($0)! == 1 ? 1 : nil }
//        .enumerated()
//        .map { index, value in
//            value != nil ? index : nil
//        }
//        .compactMap { $0 }
    
    
    var used = Set<Int>()
    var queueElement = QueueDataType2<Int>(listGraph.count)
    
    var parents: [Int: Int?] = [:]
    var distance: [Int: Int] = [:]
    
    used.insert(start)
    queueElement.enqueue(start)
    
    while !queueElement.isEmpty {
        listGraph[start].forEach {
            used.insert($0)
            queueElement.enqueue($0)
        }
        
        parents
        
        
        
        
    }
}




//s y
//3 1 XY = 2 : 1
//3 2 XY = 1 : 2
//4 1 XY = 3 : 1
//4 2 XY = 2 : 2
//4 3 XY = 1 : 3


// (Xf0_1, Yf0_1) = (Xf1 + 1, Yf1 - 2)
// (Xf0_2, Yf0_2) = (Xf1 - 1, Yf1 - 2)
// (Xf0_3, Yf0_3) = (Xf1 - 2, Yf1 + 1)
// (Xf0_4, Yf0_4) = (Xf1 - 2, Yf1 - 1)








//M_X, N_Y
//
//x + 1 <= M_X && y - 2 > 0
//x - 1 > 0 && y - 2 > 0
//x - 2 > 0 && y - 1 > 0
//x - 2 > 0 && y + 1 <= N_Y
//
//func findCountRoud(searchedXM: Int, searchedYN: Int, M_X: Int, N_Y: Int) -> UInt {
//    /// cash[y][x]
//    var cash: [[UInt]] = Array(repeating: Array(repeating: 0, count: M_X + 3), count: N_Y + 3)
//    cash[1][1] = 1
//    if searchedXM <= 2 && searchedYN <= 2 { return cash[searchedYN][searchedXM]}
//
//    for iy in 1..N_Y {
//        for jx in 1..M_X {
//            // let countRoudOfPoint: UInt
//            cash[iy][jx] =
//                ((jx + 1 <= M_X && iy - 2 > 0) ? cash[iy - 2][jx + 1] : 0) +
//                ((jx - 1 > 0 && iy - 2 > 0) ? cash[iy - 2][jx - 1] : 0) +
//                ((jx - 2 > 0 && iy - 1 > 0) ? cash[iy - 1][jx - 2] : 0) +
//                ((jx - 2 > 0 && iy + 1 <= N_Y) ? cash[iy + 1][jx - 2] : 0)
//            // cash[iy][jx] = countRoudOfPoint
//        }
//    }
//    return cash[searchedYN][searchedXM]
//}


func bfsGraph(listGraph: [Int: [Int]], start: Int, end: Int) -> Int {
    var used = Set<Int>()
    var queueElement = QueueDataType2<Int>(listGraph.count)
    
    var parents: [Int: Int?] = [:]
    var distance: [Int: Int] = [:]
    
    used.insert(start)
    queueElement.enqueue(start)
    
    while !queueElement.isEmpty, let currentElement = queueElement.dequeue() {
        for currentChild in (listGraph[currentElement] ?? []) {
            if !used.contains(currentChild) {
              used.insert(currentChild)
              queueElement.enqueue(currentChild)
              parents[currentChild] = currentElement
              distance[currentChild] = (distance[currentElement] ?? 0) + 1

              if currentChild == end {
                  return distance[end] ?? -1
              }
            }
        }
    }
    return distance[end] ?? -1
}
