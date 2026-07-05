//
//  ServiceItem.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//

// ServiceItem.swift
import SwiftUI

struct ServiceRowView: View {
    let service: ServiceItem
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: service.imageSystemName)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 4) {
                Text(service.title).font(.headline)
                if let subtitle = service.subtitle {
                    Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
                }
            }
            Spacer()
            Text(service.priceFormatted).bold()
        }
        .padding(.vertical, 8)
    }
}
