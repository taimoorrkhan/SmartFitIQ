import SwiftUI

/// The employee's app: their own sizes, PPE, scans and privacy choices.
// TODO: E-01 to E-05. These are the empty states until there is data to show.
struct EmployeeView: View {
    let user: User
    let onSignOut: () -> Void

    var body: some View {
        TabView {
            Tab("Home", systemImage: "house") {
                NavigationStack {
                    ContentUnavailableView("No scan yet", systemImage: "figure.arms.open", description: Text("Your PPE coordinator will book you in."))
                        .navigationTitle("Hi, \(user.firstName)")
                        .toolbar { AccountMenu(user: user, onSignOut: onSignOut) }
                }
            }
            Tab("PPE", systemImage: "tshirt") {
                NavigationStack {
                    ContentUnavailableView("No PPE issued yet", systemImage: "tshirt")
                        .navigationTitle("My PPE")
                }
            }
            Tab("Scans", systemImage: "list.bullet.rectangle") {
                NavigationStack {
                    ContentUnavailableView("No scans yet", systemImage: "list.bullet.rectangle")
                        .navigationTitle("My Scans")
                }
            }
            Tab("Privacy", systemImage: "lock.shield") {
                NavigationStack { PrivacyNoticeView() }
            }
        }
    }
}

#Preview {
    EmployeeView(user: User(firstName: "Alex", organisation: "Northfield Utilities", role: .employee), onSignOut: {})
}
