//
//  DetailUseCase.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

protocol DetailUseCaseProtocol {
    func execute(for id: Int) async throws -> RepositoryDetail
}

struct DetailUseCase: DetailUseCaseProtocol {
    private let detailRepo: DetailRepositoryProtocol
    
    init(_ detailRepo: DetailRepositoryProtocol) {
        self.detailRepo = detailRepo
    }
    
    func execute(for id: Int) async throws -> RepositoryDetail {
        return try await detailRepo.getRepoDetail(for: id)
    }
}
