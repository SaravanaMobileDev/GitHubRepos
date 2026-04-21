//
//  AppError.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

enum AppError: Error {
    case invalidUrl
    case network(Error)
    case decode(Error)
    case server(Int)
    case rateLimited
    case emptyQuery
    
    var errorDescription: String {
        switch self {
        case .invalidUrl: return "Invalid URL"
        case .network: return "Network Error"
        case .decode: return "Decoding Fails"
        case .server(let code): return "Server Error: \(code)"
        case .rateLimited: return "Rate limit exceeded"
        case .emptyQuery: return "Enter Search query string"
        }
    }
}
