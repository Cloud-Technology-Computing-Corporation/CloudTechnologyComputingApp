//
//  PhotoGalleryView.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//

// PhotoGalleryView.swift
import SwiftUI

struct PhotoGalleryView: View {
    // Replace with your asset names
    let images = ["seo", "web", "server", "ai", "cloud", "ads"]
    let cols = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            LazyVGrid(columns: cols, spacing: 12) {
                ForEach(images, id: \.self) { name in
                    Image(name)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 160)
                        .clipped()
                        .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationTitle("Gallery")
    }
}
