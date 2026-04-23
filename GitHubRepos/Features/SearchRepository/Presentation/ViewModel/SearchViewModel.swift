//
//  SearchViewModel.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation
import SwiftUI

enum ViewState: Equatable {
    case idle
    case loading
    case success([Repository])
    case empty
    case error(String)
}

@Observable
@MainActor
final class SearchViewModel {
    var query: String = ""
    var state: ViewState = .idle
    
    private let useCase: SearchRepositoryUseCase
    private var task: Task<Void, Never>?
    
    init(_ useCase: SearchRepositoryUseCase) {
        self.useCase = useCase
    }
    
    func onQueryChanged() {
        task?.cancel()
        
        task = Task { [weak self] in
            guard let self else { return }
            try? await Task.sleep(nanoseconds: 500_000_000)
            guard !Task.isCancelled else { return }
            await self.search()
        }
    }
    
    func search() async {
        guard !query.isEmpty else {
            state = .idle
            return
        }
        state = .loading
        do {
            let repos: [Repository] = try await useCase.execute(query.lowercased())
            state = .success(repos)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
