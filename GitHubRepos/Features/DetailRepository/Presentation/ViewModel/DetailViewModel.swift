//
//  DetailViewModel.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import Foundation

enum DetailViewState {
    case idle
    case loading
    case success(RepositoryDetail)
    case error(String)
}

@Observable
@MainActor
final class DetailViewModel {
    var state: DetailViewState = .idle
    private var useCase: DetailUseCase
    private var id: Int
    
    init(_ id: Int, _ useCase: DetailUseCase,) {
        self.id = id
        self.useCase = useCase
    }
    
    func getDetail() async {
        state = .loading
        
        do {
            let detail = try await useCase.execute(for: id)
            state = .success(detail)
        } catch {
            state = .error(error.localizedDescription)
        }
    }
}
