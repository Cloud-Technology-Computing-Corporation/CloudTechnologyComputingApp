//
//  TestimonialStripView.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//

// TestimonialStripView.swift
import SwiftUI

struct TestimonialStripView: View {
    let testimonials: [(String, String, String)] = [
        ("\"300% revenue increase after SEO overhaul.\"", "Carpet Cleaning Client", "star.fill"),
        ("\"250% income boost after going independent.\"", "Rideshare Entrepreneur", "bolt.heart"),
        ("\"Rankings climbing for 'Houston mechanic'.\"", "Auto Shop Owner", "wrench.and.screwdriver")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("What clients say").font(.headline).padding(.horizontal)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(0..<testimonials.count, id: \.self) { i in
                        let t = testimonials[i]
                        VStack(alignment: .leading, spacing: 8) {
                            Image(systemName: t.2).font(.largeTitle)
                            Text(t.0).font(.subheadline)
                            Text("— " + t.1).font(.footnote).foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(width: 260, alignment: .leading)
                        .background(.ultraThinMaterial)
                        .cornerRadius(16)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}
