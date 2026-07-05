//
//  ServiceItem.swift
//  CloudTechnologyComputing
//
//  Model representing a sellable digital service.
//

import Foundation

struct ServiceItem: Identifiable, Codable, Equatable {
    let id: String
    let title: String
    let subtitle: String?
    let priceCents: Int
    let currency: String?
    let billingPeriod: String?
    let highlightPoints: [String]
    let imageSystemName: String
    let paymentLink: String?
    let isSubscription: Bool?
    
    // ✅ NEW: Array of image asset names for the detail view carousel
    let gallery: [String]?
    
    // Optional: for grouping in lists or filtering
    let category: String?

    var priceFormatted: String {
        let dollars = Double(priceCents) / 100.0
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = currency ?? "USD"
        return formatter.string(from: NSNumber(value: dollars)) ?? "$\(dollars)"
    }
}

