//
//  AppContainer.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import Foundation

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
