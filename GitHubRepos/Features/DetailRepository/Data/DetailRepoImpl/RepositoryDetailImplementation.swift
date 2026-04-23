//
//  RepositoryDetailImplementation.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

final class RepositoryDetailImplementation {
    private let apiClient: APIClient
    
    private var cache: [Int: RepositoryDetail] = [:]
    
    init(_ apiClient: APIClient) {
        self.apiClient = apiClient
    }
}

extension RepositoryDetailImplementation: DetailRepositoryProtocol {
    func getRepoDetail(for id: Int) async throws -> RepositoryDetail {
        if let cachedRepo = cache[id] {
            return cachedRepo
        }
        let endpoint = Endpoint(path: Constant.repoPath + "/\(id)")
        
        guard let url = endpoint.url else { throw AppError.invalidUrl }
        let request = URLRequest(url: url)
        let response: RepositoryDetailDTO = try await apiClient.request(request)
        
        let repoDetail = response.toDomain()
        cache[id] = repoDetail
        return repoDetail
    }
}
