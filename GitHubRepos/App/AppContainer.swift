//
//  AppContainer.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation
import SwiftUI

final class AppContainer {
    private lazy var apiClient = APIClient(.shared)
    
    private lazy var repository: ReposRepositoryImpl = {
        ReposRepositoryImpl(apiClient)
    }()
    
    private lazy var useCase: SearchRepositoryUseCaseImpl = {
        SearchRepositoryUseCaseImpl(repository)
    }()
    
    func makeViewModel() -> SearchViewModel {
        return SearchViewModel(useCase)
    }
}

extension AppContainer {
    func makeDetailView(repo: Repository) -> some View {
        let repository = RepositoryDetailImplementation(apiClient)
        let useCase = DetailUseCase(repository)
        
        let detailVM = DetailViewModel(repo.id, useCase)
        
        return DetailView(repo: repo, viewModel: detailVM)
        
    }
}
