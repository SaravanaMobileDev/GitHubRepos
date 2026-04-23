//
//  RepositoryDetailDTO.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

struct RepositoryDetailDTO: Decodable {
    let id: Int
    let name: String
    let description: String?
    let owner: OwnerDTO
    let stargazers_count: Int
    let forks_count: Int
    let created_at: String
    let updated_at: String
    let pushed_at: String
    
    struct OwnerDTO: Decodable {
        let login: String
        let avatar_url: String
    }
}

extension RepositoryDetailDTO {
    func toDomain() -> RepositoryDetail {
        RepositoryDetail(
            id: self.id,
            name: self.name,
            description: self.description,
            ownerName: self.owner.login,
            starsCount: self.stargazers_count,
            forkCount: self.forks_count,
            avatarUrl: self.owner.avatar_url,
            createdDate: self.created_at,
            lastUpdatedDate: self.updated_at,
            lastPushedDate: self.pushed_at
        )
    }
}
