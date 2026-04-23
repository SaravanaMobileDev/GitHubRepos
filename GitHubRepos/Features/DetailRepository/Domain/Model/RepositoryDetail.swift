//
//  RepositoryDetail.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

struct RepositoryDetail: Identifiable, Equatable {
    var id: Int
    var name: String
    var description: String?
    var ownerName: String
    var starsCount: Int
    var forkCount: Int
    var avatarUrl: String
    var createdDate: String
    var lastUpdatedDate: String
    var lastPushedDate: String
}

extension RepositoryDetail {
    mutating func fromRepo(_ repository: Repository) {
        self.id = repository.id
        self.avatarUrl = repository.avatarURL
        self.starsCount = repository.stars
        self.name = repository.name
        self.forkCount = 0
        self.ownerName = repository.ownerName
        self.createdDate = ""
        self.lastPushedDate = ""
        self.lastUpdatedDate = ""
    }
}
