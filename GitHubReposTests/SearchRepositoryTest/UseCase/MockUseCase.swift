//
//  MockUseCase.swift
//  GitHubReposTests
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Testing
@testable import GitHubRepos

final class MockUseCase: SearchRepositoryUseCase {

    var result: Result<[Repository], Error> = .success([])
    func execute(_ query: String) async throws -> [Repository] {
        try result.get()
    }

}
