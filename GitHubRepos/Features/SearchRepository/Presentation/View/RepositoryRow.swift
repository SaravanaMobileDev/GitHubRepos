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
        HStack(alignment: .center, spacing: 12) {
            CachedImageView(urlString: repo.avatarURL)
                .frame(width: 40, height: 40, alignment: .center)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(repo.name)
                    .font(.headline)
                    .lineLimit(1)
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
    RepositoryRow(repo: Repository.init(id: 1, name: "Super", description: "Opening the emoji picker in Xcode is the same as anywhere on macOS.", stars: 544342, ownerName: "Rajini", avatarURL: "https://avatars.githubusercontent.com/u/42816656?v=4"))
}
