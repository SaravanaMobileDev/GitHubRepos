//
//  Endpoint.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

struct Endpoint {
    let path: String
    var queryItems: [URLQueryItem]?
    
    var url: URL? {
        var urlComponents = URLComponents(string: Constant.baseURL)
        urlComponents?.path = path
        urlComponents?.queryItems = queryItems
        return urlComponents?.url
    }
}
