//
//  GitHubReposApp.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import SwiftUI

@main
struct GitHubReposApp: App {
    private let appContainer = AppContainer()
    var body: some Scene {
        WindowGroup {
            SearchView(viewModel: appContainer.makeViewModel())
        }
    }
}
