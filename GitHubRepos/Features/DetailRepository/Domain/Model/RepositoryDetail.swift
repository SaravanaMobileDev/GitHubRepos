//
//  RepositoryDetail.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

struct RepositoryDetail: Identifiable, Equatable {
    let id: Int
    let name: String
    let description: String?
    let ownerName: String
    let starsCount: Int
    let forkCount: Int
    let avatarUrl: String
    let createdDate: String
    let lastUpdatedDate: String
    let lastPushedDate: String
}
