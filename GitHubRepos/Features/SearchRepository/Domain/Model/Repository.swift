//
//  Repository.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

struct Repository: Identifiable, Decodable {
    let id: Int
    let name: String
    let description: String?
    let stars: Int
    let ownerName: String
    let avartarURL: String
}
