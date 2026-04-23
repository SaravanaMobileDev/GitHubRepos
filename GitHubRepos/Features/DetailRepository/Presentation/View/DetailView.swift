//
//  DetailView.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 23/04/26.
//

import SwiftUI

struct DetailView: View {
    let repo: Repository
    @State var viewModel: DetailViewModel
    
    var body: some View {
        content
            .navigationTitle(repo.name)
            .task {
                await viewModel.getDetail()
            }
    }
}

//MARK: - VIEW BUILDER
extension DetailView {
    @ViewBuilder
    var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView()
        case .success(let repo):
            ScrollView {
                VStack(spacing: 16) {
                    header(repo)
                    description(repo)
                    stats(repo)
                }
                .padding()
            }
        case .error(let message):
            Text(message)
                .foregroundStyle(.red)
        }
    }
}

//MARK: - UICOMPONENTS
private extension DetailView {
    func header(_ repo: RepositoryDetail) -> some View {
        VStack(alignment: .center, spacing: 12) {
            CachedImageView(urlString: repo.avatarUrl)
                .frame(width: 150, height: 150)
                .clipShape(Circle())
            VStack() {
                Text(repo.name).font(.title2).bold()
                Text(repo.ownerName).font(.body).foregroundStyle(.gray)
            }
        }
    }
    
    func description(_ repo: RepositoryDetail) -> some View {
        Text(repo.description ?? "").font(.body)
    }
    
    func stats(_ repo: RepositoryDetail) -> some View {
        HStack(spacing: 24) {
            stat("⭐", repo.starsCount)
            stat("🍴", repo.forkCount)
            stat("📅", formatDate(repo.lastUpdatedDate))
            
        }
    }
    
    func stat(_ title: String, _ value: Any) -> some View {
        HStack {
            Text(title).font(.caption)
            Text("\(value)").bold()
        }
    }
    
    func formatDate(_ value: String) -> String {
        guard let date = ISO8601DateFormatter().date(from: value) else {
            return ""
        }
        
        return date.formatted(.relative(presentation: .named))
    }
}

