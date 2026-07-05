//
//  CartView.swift
//  CloudTechnologyComputing
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cart: CartManager
    @State private var showSafari = false
    @State private var safariURL: URL? = nil
    @State private var showMail = false
    @State private var showAlert = false
    
    var body: some View {
        VStack {
            if cart.items.isEmpty {
                ContentUnavailableView("Your cart is empty", systemImage: "cart", description: Text("Browse services and add them to your cart."))
            } else {
                List {
                    ForEach(cart.items) { item in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(item.service.title).font(.headline)
                                Text(item.service.priceFormatted).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Stepper(value: Binding(
                                get: { item.quantity },
                                set: { newVal in
                                    let li = item
                                    if newVal > item.quantity {
                                        cart.increment(li)
                                    } else if newVal < item.quantity {
                                        cart.decrement(li)
                                    }
                                }), in: 1...99) {
                                Text("Qty: \(item.quantity)")
                            }
                        }
                        .swipeActions(edge: .trailing) {
                            Button(role: .destructive) {
                                cart.remove(item.service)
                            } label: {
                                Label("Remove", systemImage: "trash")
                            }
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Subtotal")
                        Spacer()
                        Text(cart.subtotalFormatted).bold()
                    }
                    
                    Button {
                        if cart.items.count == 1,
                           let link = cart.items.first?.service.paymentLink,
                           let url = URL(string: link) {
                            safariURL = url
                            showSafari = true
                        } else {
                            // multi-item or missing link → email invoice flow
                            if MailView.canSendMail() {
                                showMail = true
                            } else {
                                showAlert = true
                            }
                        }
                    } label: {
                        Label(cart.items.count == 1 ? "Pay Securely" : "Request Invoice", systemImage: cart.items.count == 1 ? "creditcard" : "envelope")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .sheet(isPresented: $showSafari) {
                        if let url = safariURL {
                            SafariView(url: url)
                        }
                    }
                    .sheet(isPresented: $showMail) {
                        MailView(
                            subject: "New Order from iOS App",
                            recipients: [AppConfig.supportEmail],
                            body: emailBody()
                        )
                    }
                    .alert("Email not configured", isPresented: $showAlert, actions: {
                        Button("OK", role: .cancel) {}
                    }, message: {
                        Text("We couldn't open the Mail app. Please email \(AppConfig.supportEmail) with your order details or use our website checkout.")
                    })
                }
                .padding()
            }
        }
        .navigationTitle("Cart")
    }
    
    private func emailBody() -> String {
        var lines: [String] = []
        lines.append("Hello \(AppConfig.companyName) Team,")
        lines.append("I'd like to place an order for the following services:")
        lines.append("")
        for item in cart.items {
            lines.append("- \(item.service.title) x\(item.quantity) · \(item.service.priceFormatted) each")
        }
        lines.append("")
        lines.append("Subtotal: \(cart.subtotalFormatted)")
        lines.append("")
        lines.append("Please reply with next steps and an invoice. Thank you!")
        return lines.joined(separator: "\n")
    }
}
