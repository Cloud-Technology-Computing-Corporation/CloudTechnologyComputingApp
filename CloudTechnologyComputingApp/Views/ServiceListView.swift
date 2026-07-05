//
//  ServiceListView.swift
//  CloudTechnologyComputing
//

import SwiftUI

struct ServiceListView: View {
    @StateObject private var store = ServicesStore()
    @EnvironmentObject var cart: CartManager
    
    var body: some View {
        NavigationStack {
            List {
                // ✅ Custom header section
                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Cloud Technology Computing")
                            .font(.title)
                            .fontWeight(.bold)
                        Text("Your trusted cloud & digital services partner")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 8)
                }
                
                // Existing list of services
                ForEach(store.services) { service in
                    NavigationLink {
                        ServiceDetailView(service: service)
                    } label: {
                        ServiceRowView(service: service)
                    }
                    .swipeActions {
                        Button {
                            cart.add(service)
                        } label: {
                            Label("Add", systemImage: "cart.badge.plus")
                        }
                        .tint(.blue)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .toolbar {
                NavigationLink {
                    CartView()
                } label: {
                    HStack {
                        Image(systemName: "cart")
                        if cart.items.count > 0 {
                            Text("\(cart.items.count)")
                        }
                    }
                }
            }
        }
    }
}
