//
//  ContactView.swift
//  CloudTechnologyComputingApp
//
//  Created by Jhon Arzu-Gil on 8/14/25.
//

// ContactView.swift
import SwiftUI

struct ContactView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var message = ""
    @State private var showMail = false

    var body: some View {
        Form {
            Section(header: Text("Your Info")) {
                TextField("Name", text: $name)
                TextField("Email", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
            }
            Section(header: Text("Message")) {
                TextField("How can we help?", text: $message, axis: .vertical)
                    .lineLimit(4...8)
            }
            Section {
                Button {
                    if MailView.canSendMail() { showMail = true }
                } label: { Label("Email Us", systemImage: "envelope") }
                .sheet(isPresented: $showMail) {
                    MailView(
                        subject: "Inquiry from iOS app",
                        recipients: [AppConfig.supportEmail],
                        body: "Name: \(name)\nEmail: \(email)\n\n\(message)"
                    )
                }

                Link(destination: AppConfig.websiteURL) {
                    Label("Visit Website", systemImage: "safari")
                }
            }
        }
        .navigationTitle("Contact")
    }
}
