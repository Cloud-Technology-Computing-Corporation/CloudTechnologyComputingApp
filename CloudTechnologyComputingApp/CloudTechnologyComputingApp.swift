//
//  CloudTechnologyComputingApp.swift
//  CloudTechnologyComputing
//

import SwiftUI

@main
struct CloudTechnologyComputingApp: App {
    @StateObject private var cart = CartManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(cart)
        }
    }
}
