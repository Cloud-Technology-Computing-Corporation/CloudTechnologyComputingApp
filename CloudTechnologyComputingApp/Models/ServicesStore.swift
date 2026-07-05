//
//  ServicesStore.swift
//  CloudTechnologyComputing
//
//  Loads services from the bundled JSON file.
//

import Foundation

final class ServicesStore: ObservableObject {
    @Published var services: [ServiceItem] = []
    
    init() { load() }
    
    func load() {
        guard let url = Bundle.main.url(forResource: "services", withExtension: "json") else {
            print("⚠️ services.json not found in bundle.")
            services = []
            return
        }
        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([ServiceItem].self, from: data)
            services = decoded
        } catch {
            print("⚠️ Failed to decode services.json: \(error)")
            services = []
        }
    }
}
