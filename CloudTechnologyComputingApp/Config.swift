//
//  Config.swift
//  CloudTechnologyComputing
//
//  Central app configuration.
//

import Foundation

enum AppConfig {
    static let companyName = "Cloud Technology Computing"
    static let supportEmail = "admin@cloudtechnologycomputing.com"
    static let websiteURL = URL(string: "https://www.cloudtechnologycomputing.com")!
    // If a service doesn't have a dedicated payment link, we’ll fall back to this URL.
    static let fallbackCheckoutURL = URL(string: "https://www.cloudtechnologycomputing.com/form")!
}
