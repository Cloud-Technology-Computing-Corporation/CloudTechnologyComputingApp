//
//  CartManager.swift
//  CloudTechnologyComputing
//
//  Simple cart manager for non-IAP checkout (external payment or email invoice).
//

import Foundation
import Combine

final class CartManager: ObservableObject {
    @Published private(set) var items: [LineItem] = []
    @Published var showPurchaseSuccess = false
    @Published var showPurchaseFailure = false
    
    struct LineItem: Identifiable, Equatable {
        let id: String
        let service: ServiceItem
        var quantity: Int
    }
    
    func add(_ service: ServiceItem) {
        if let idx = items.firstIndex(where: { $0.service.id == service.id }) {
            items[idx].quantity += 1
        } else {
            items.append(LineItem(id: service.id, service: service, quantity: 1))
        }
    }
    
    func remove(_ service: ServiceItem) {
        guard let idx = items.firstIndex(where: { $0.service.id == service.id }) else { return }
        items.remove(at: idx)
    }
    
    func increment(_ item: LineItem) {
        if let idx = items.firstIndex(of: item) {
            items[idx].quantity += 1
        }
    }
    
    func decrement(_ item: LineItem) {
        if let idx = items.firstIndex(of: item) {
            items[idx].quantity = max(1, items[idx].quantity - 1)
        }
    }
    
    func clear() {
        items.removeAll()
    }
    
    var subtotalCents: Int {
        items.reduce(0) { $0 + ($1.service.priceCents * $1.quantity) }
    }
    
    var subtotalFormatted: String {
        let dollars = Double(subtotalCents) / 100.0
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        return formatter.string(from: NSNumber(value: dollars)) ?? "$\(dollars)"
    }
}
