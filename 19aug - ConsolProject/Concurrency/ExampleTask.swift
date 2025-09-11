//
//  ExampleTask.swift
//  19aug - ConsolProject
//
//  Created by artem on 20.09.25.
//

import Foundation
import Combine

// Заглушка отображния6 имитирует поведение List из SwiftUI с пагинацией
@MainActor
class ExmpleConcurency {
    private var viewModel: MyViewModel = MyViewModel()
    private var cancellable = Set<AnyCancellable>()
    
    func start() {
        print(TaskPriority.high.rawValue)
        print(TaskPriority.userInitiated.rawValue)
        print(Task.currentPriority.rawValue)
        
        viewModel.$pages.sink{ pages in
            print("Pages:\(pages.map {" \($0.text)"})")
        }
        .store(in: &cancellable)
        
        viewModel.$error
            .compactMap {$0}
            .sink { error in
            print("Error Page")
        }
        .store(in: &cancellable)
        
        Task.detached(priority: .userInitiated) { [weak self] in
            while true {
                let input = readLine()
                if input == "+" {
                    await self?.viewModel.loadNextPage()
                }
            }
        }
    }
}

enum MyError: Error {
    case firstError
    case badData(String = "Кривые данные")
    
    var description: String {
        switch self {
        case .firstError:
            return "Первая ошибка"
        case .badData(let errorMessage):
            return errorMessage
        }
    }
}

struct Page: Codable {
    let text: String
}


struct NetWorkMock {
    /// загрузка с траницы, начинается с нулевой страницы
    /// - Parameter numberPage: номер страницы
    func fetchNaxtPage(_ numberPage: Int) async throws -> String {
        var nextPageText: String
        if var newPageText: String? = "\(numberPage)" {
            nextPageText = newPageText!
        } else {
            throw MyError.firstError
        }
        return nextPageText
    }
}

@MainActor
class MyViewModel: ObservableObject {
    private let network = NetWorkMock()
    private var currentPageIndex = 0
    private let maxPageIndex = 9
    @Published var pages: [Page] = []
    @Published var error: String?
    
    var isAllPages: Bool {
        currentPageIndex < maxPageIndex
    }
    
    func loadNextPage() async {
        if true {
            do {
                let newCurrentInex = currentPageIndex + 1
                let newPageText = try await network.fetchNaxtPage(newCurrentInex)
                pages.append(Page(text: newPageText))
                currentPageIndex = newCurrentInex
            }
            catch {
                self.error = ((error as? MyError)?.description) ?? error.localizedDescription
            }
        }
    }
}
