//
//  APIClient.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import Foundation

actor APIClient {
    private let session: URLSession
    
    init(_ session: URLSession) {
        self.session = session
    }
}

@available(iOS 16.0, *)
extension APIClient {
    func request<T: Decodable>(_ request: URLRequest) async throws -> [T] {
        do {
            let (data, response) = try await session.data(for: request)
            guard let httpsRes = response as? HTTPURLResponse else { throw AppError.network(URLError(.badServerResponse)) }
            
            switch httpsRes.statusCode {
            case 200..<300:
                return try JSONDecoder().decode([T].self, from: data)
            case 403:
                throw AppError.rateLimited
            default: throw AppError.server(httpsRes.statusCode)
            }
        } catch {
            throw AppError.network(error)
        }
        
    }
}

extension APIClient {
    func request<T: Decodable>(_ request: URLRequest, _ completionHandler: @escaping(Result<[T], AppError>) -> Void) {
        let task = session.dataTask(with: request) { data, res, error in
            if error != nil {
                completionHandler(.failure(.invalidUrl))
            }
            do {
                guard let httpRes = res as? HTTPURLResponse,
                      let data = data else { return completionHandler(.failure(.invalidUrl)) }
                switch httpRes.statusCode {
                case 200..<300:
                    let result = try JSONDecoder().decode([T].self, from: data)
                    completionHandler(.success(result))
                case 403: completionHandler(.failure(.rateLimited))
                default: completionHandler(.failure(.server(httpRes.statusCode)))
                }
            } catch let error {
                completionHandler(.failure(.decode(error)))
            }
        }
        task.resume()
    }
}
