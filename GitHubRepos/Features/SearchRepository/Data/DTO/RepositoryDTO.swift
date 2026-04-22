//
//  RepositoryDTO.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation
struct SearchReponseDTO: Decodable {
    let items: [RepositoryDTO]
}

struct RepositoryDTO: Decodable {
    let id: Int
    let name: String
    let description: String?
    let startgazers_count: Int
    let owner: OwnerDTO
    
    struct OwnerDTO: Decodable {
        let login: String
        let avatar_url: String
    }
}
