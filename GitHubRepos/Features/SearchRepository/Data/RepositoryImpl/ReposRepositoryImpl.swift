//
//  ReposRepositoryImpl.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation

final class ReposRepositoryImpl {
    private let apiClient: APIClient
    
    init(_ apiClient: APIClient) {
        self.apiClient = apiClient
    }
}

extension ReposRepositoryImpl: ReposRepositoryProtocol {
    func searchRepos(_ query: String) async throws -> [Repository] {
        let endPoint = Endpoint(
            path: Constant.path,
            queryItems: [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "sort",value: "stars"),
                URLQueryItem(name: "per_page", value: "20")
            ]
        )
        guard let url = endPoint.url else { throw AppError.invalidUrl }
        let request = URLRequest(url: url)
        let response: SearchReponseDTO = try await apiClient.request(request)
        return response.items.map { RepositoryMapper.map($0) }
    }
}
