//
//  ReposRepositoryProtocol.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

protocol ReposRepositoryProtocol {
    func searchRepos(_ query: String) async throws -> [Repository]
}
