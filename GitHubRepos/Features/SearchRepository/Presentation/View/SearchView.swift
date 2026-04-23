//
//  ContentView.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 21/04/26.
//

import SwiftUI

struct SearchView: View {
    @State var viewModel: SearchViewModel
    let container: AppContainer
    
    init(_ appContainer: AppContainer) {
        self.container = appContainer
        _viewModel = State(initialValue: appContainer.makeViewModel())
    }
    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Repositories")
        }
        .searchable(text: $viewModel.query)
        .onChange(of: viewModel.query) { _ , _ in
            viewModel.onQueryChanged()
        }
    }
}

extension SearchView {
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle:
            Text("Start typing to search")
        case .loading:
            ProgressView()
        case .success(let repos):
            List(repos) { repo in
                NavigationLink {
                    container.makeDetailView(repo: repo)
                } label: {
                    RepositoryRow(repo: repo)
                }
            }
        case .empty:
            Text("No item found")
        case .error(let string):
            Text(string).foregroundStyle(.red)
        }
    }
}

#Preview {
    SearchView(AppContainer())
}
