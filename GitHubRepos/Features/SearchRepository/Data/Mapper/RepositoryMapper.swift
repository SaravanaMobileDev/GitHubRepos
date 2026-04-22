//
//  RepositoryMapper.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation

struct RepositoryMapper {
    static func map(_ dto: RepositoryDTO) -> Repository {
        return Repository(
            id: dto.id,
            name: dto.name,
            description: dto.description,
            stars: dto.startgazers_count,
            ownerName: dto.owner.login,
            avartarURL: dto.owner.avatar_url
        )
    }
}
