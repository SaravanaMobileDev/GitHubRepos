//
//  ImageLoader.swift
//  GitHubRepos
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import SwiftUI

@Observable
@MainActor
final class ImageLoader {
    var image: UIImage?
    
    func loadImage(from urlString: String) async {
        if let cached = ImageCache.cache.object(forKey: urlString as NSString) {
            self.image = cached
            return
        }
        
        guard let url = URL(string: urlString) else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            if let image = UIImage(data: data) {
                ImageCache.cache.setObject(image, forKey: urlString as NSString)
                self.image = image
            }
        } catch {
            // Catch error
        }
    }
}
