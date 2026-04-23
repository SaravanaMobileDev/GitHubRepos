//
//  SearchRepositoryUseCase.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

protocol SearchRepositoryUseCase {
    func execute(_ query: String) async throws -> [Repository]
}

final class SearchRepositoryUseCaseImpl: SearchRepositoryUseCase {
    private let repository: ReposRepositoryProtocol
    
    init(_ repository: ReposRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(_ query: String) async throws -> [Repository] {
        guard !query.isEmpty else { return [] }
        
        return try await repository.searchRepos(query)
    }
}
