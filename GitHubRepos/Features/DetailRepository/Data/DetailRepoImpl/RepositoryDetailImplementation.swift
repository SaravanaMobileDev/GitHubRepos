//
//  RepositoryDetailImplementation.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

final class RepositoryDetailImplementation {
    private let apiClient: APIClient
    
    init(_ apiClient: APIClient) {
        self.apiClient = apiClient
    }
}

extension RepositoryDetailImplementation: DetailUseCaseProtocol {
    func execute(for id: Int) async throws -> RepositoryDetail {
        let endpoint = Endpoint(path: Constant.path + "\(id)")
        
        guard let url = endpoint.url else { throw AppError.invalidUrl }
        let request = URLRequest(url: url)
        let response: RepositoryDetailDTO = try await apiClient.request(request)
        return response.toDomain()
    }
}
