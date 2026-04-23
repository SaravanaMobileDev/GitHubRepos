//
//  DetailRepository.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

protocol DetailRepositoryProtocol {
    func getRepoDetail(for id: Int) async throws -> RepositoryDetail
}
