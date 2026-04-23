//
//  CachedImageView.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import SwiftUI

struct CachedImageView: View {
    let urlString: String
    @State private var imageLoader = ImageLoader()
    
    var body: some View {
        content
            .frame(width: 40, height: 40, alignment: .center)
            .clipShape(Circle())
            .task(id: urlString) {
                await imageLoader.loadImage(from: urlString)
            }
    }
}

extension CachedImageView {
    @ViewBuilder
    private var content: some View {
        if let image = imageLoader.image {
            Image(uiImage: image)
                .resizable()
        } else {
            ProgressView()
        }
    }
}

#Preview {
    CachedImageView(urlString: "")
}
