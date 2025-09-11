//
//  DFS.swift
//  19aug - ConsolProject
//
//  Created by artem on 10.02.26.
//

import Foundation

func startDFS() {
//    let initPage = "111"
//    let targetPage = "abc"
//    var graphList: [String: [String]] = [initPage: ["targetPage"]]
//
//    for _ in 0..<3 {
//        if graphList[initPage]?.contains(targetPage) != true {
//            guard var currentPageList = graphList[initPage] else {
//                continue
//            }
//            currentPageList.append(targetPage)
//            
//            print("Step")
//        }
//    }
    findPath()
    
}

// N - количество страниц, M - количество записей в отчетах(количество переходов)
// names - название страниц
// startName - стартовая страница
// a b - переходы(M строк)
// a c
// a d
// ....



func findPath() {
    // MARK: - Read Input
    let NMArray = readCompositeLine().map { Int($0)! }
    let _ = readCompositeLine()
    

    let NVer = NMArray[0]
    let MDug = NMArray[1]
    let startPage = readLine()!
    var graphList: [String: [String]] = [:]
    
    for _ in 0..<MDug {
        let arrayNote = readCompositeLine()
        let initPage = arrayNote[0]
        let targetPage = arrayNote[1]
        
        if (graphList[initPage]?.contains(targetPage)) != true {
            if graphList[initPage] == nil {
                graphList[initPage] = [targetPage]
            } else {
                graphList[initPage]?.append(targetPage)
            }
        }
    }
    
    // MARK: - logic
    var visitedPages = Set<String>()
    var stack = [startPage]
    
    while let currentPage = stack.popLast() {
        guard !visitedPages.contains(currentPage) else {
            continue
        }
        
        visitedPages.insert(currentPage)
        for childPage in (graphList[currentPage] ?? []).reversed() where !visitedPages.contains(childPage) {
            stack.append(childPage)
        }
    }
    
    print(NVer - visitedPages.count)
}

func dfs() {
    let adj = [[Int]]()
    let n = adj.count
    var visited = Array(repeating: false, count: n)
    dfsRecursive(0, adj: adj, visited: &visited, visit: { print($0) })
}

/// - Parameters:
///   - v: Стартовая (текущая) вершина, с которой начинается/продолжается обход.
///   - adj: Список смежности графа. `adj.count` — количество вершин.
///   - visited: Массив флагов посещения вершин (длина должна быть равна `adj.count`).
///              Мутируется внутри функции.
///   - visit: Замыкание, вызываемое ровно один раз для каждой впервые посещённой вершины.
///
/// - Complexity:
///   Время: `O(V + E)` для связной компоненты, достижимой из `v`.
///   Память: `O(V)` на `visited` + `O(depth)` на стек рекурсии (глубина DFS).
func dfsRecursive(_ v: Int, adj: [[Int]], visited: inout [Bool], visit: (Int) -> Void) {
    visited[v] = true
    visit(v)

    for to in adj[v] where !visited[to] {
        dfsRecursive(to, adj: adj, visited: &visited, visit: visit)
    }
}


func readCompositeLine() -> [String] {
    readLine()!.split(separator: " ").map(\.description)
}
