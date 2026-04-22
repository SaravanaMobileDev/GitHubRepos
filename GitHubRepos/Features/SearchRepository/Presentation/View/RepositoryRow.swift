//
//  RepositoryRow.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import SwiftUI

struct RepositoryRow: View {
    let repo: Repository
    var body: some View {
        LazyHStack(alignment: .top, spacing: 12) {
            AsyncImage(url: URL(string: repo.avartarURL)) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 40, height: 40)
            .clipShape(Circle())
            
            LazyVStack(alignment: .leading, spacing: 4) {
                Text(repo.name)
                    .font(.headline)
                Text(repo.description ?? "")
                    .font(.subheadline)
                    .lineLimit(2)
                Text("🌟 \(repo.stars)")
                    .font(.caption)
            }
        }
    }
}

#Preview {
    RepositoryRow(repo: Repository.init(id: 1, name: "Super", description: "", stars: 5, ownerName: "Rajini", avartarURL: "https://avatars.githubusercontent.com/u/26993056?v=4"))
}
