//
//  ServiceDetailView.swift
//  CloudTechnologyComputing
//

// ServiceDetailView.swift
import SwiftUI

struct ServiceDetailView: View {
    let service: ServiceItem
    @EnvironmentObject var cart: CartManager
    @State private var showSafari = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // --- NEW: Photo carousel ---
                if let gallery = service.gallery, !gallery.isEmpty {
                    TabView {
                        ForEach(gallery, id: \.self) { name in
                            Image(name)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 220)
                                .clipped()
                                .cornerRadius(12)
                                .padding(.horizontal)
                        }
                    }
                    .frame(height: 240)
                    .tabViewStyle(PageTabViewStyle())
                }

                // header
                HStack {
                    Image(systemName: service.imageSystemName).font(.system(size: 36))
                    VStack(alignment: .leading) {
                        Text(service.title).font(.title2).bold()
                        if let s = service.subtitle {
                            Text(s).foregroundStyle(.secondary)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)

                // bullets
                if !service.highlightPoints.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(service.highlightPoints, id: \.self) { p in
                            HStack(alignment: .top) {
                                Image(systemName: "checkmark.circle.fill")
                                Text(p)
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                // price + buttons
                HStack {
                    Text(service.priceFormatted).font(.title3).bold()
                    if let period = service.billingPeriod {
                        Text("· \(period)").foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal)

                HStack(spacing: 12) {
                    Button {
                        cart.add(service)
                    } label: {
                        Label("Add to Cart", systemImage: "cart.badge.plus")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)

                    if let link = service.paymentLink, let url = URL(string: link) {
                        Button { showSafari = true } label: {
                            Label("Buy Now", systemImage: "creditcard")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .sheet(isPresented: $showSafari) {
                            SafariView(url: url)
                        }
                    }
                }
                .padding(.horizontal)

                Divider().padding(.horizontal)
                TestimonialStripView().padding(.bottom, 24) // NEW
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
