//
//  AboutView.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//
// AboutView.swift
import SwiftUI

struct AboutView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image("tech")
                    .resizable().scaledToFill()
                    .frame(height: 200).clipped()
                    .cornerRadius(12)

                Text("About Cloud Technology Computing").font(.title2).bold()
                Text("We build high‑performance cloud, AI, and mobile solutions for SMBs. From SEO to custom chatbots and multi‑cloud hosting, we deliver outcomes, not buzzwords.")

                TestimonialStripView()
            }
            .padding()
        }
        .navigationTitle("About")
    }
}

