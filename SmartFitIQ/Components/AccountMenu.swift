import SwiftUI

/// Navigation bar menu showing who is signed in, with the sign-out action.
struct AccountMenu: View {
    let user: User
    let onSignOut: () -> Void

    var body: some View {
        Menu {
            Section("\(user.firstName), \(user.organisation)") {
                Button("Sign out", systemImage: "rectangle.portrait.and.arrow.right", role: .destructive, action: onSignOut)
            }
        } label: {
            Label("Account", systemImage: "person.crop.circle")
        }
    }
}
