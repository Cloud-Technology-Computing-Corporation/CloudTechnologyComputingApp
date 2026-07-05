//
//  ContentView.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//

// ContentView.swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                // Optional: a simple Home wrapper (or show services directly)
                ServiceListView()
            }
            .tabItem { Label("Services", systemImage: "list.bullet.rectangle") }

            NavigationStack {
                PhotoGalleryView()
            }
            .tabItem { Label("Gallery", systemImage: "photo.on.rectangle") }

            NavigationStack {
                AboutView()
            }
            .tabItem { Label("About", systemImage: "info.circle") }

            NavigationStack {
                ContactView()
            }
            .tabItem { Label("Contact", systemImage: "envelope") }
        }
    }
}

#Preview {
    ContentView()
}
