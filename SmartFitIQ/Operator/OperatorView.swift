import SwiftUI

/// The operator's app: onboard and scan participants.
struct OperatorView: View {
    private enum Section { case home, participants, queue }

    let user: User
    let onSignOut: () -> Void

    @State private var section = Section.home
    @State private var isOnboarding = false

    var body: some View {
        TabView(selection: $section) {
            Tab("Home", systemImage: "house", value: .home) {
                NavigationStack {
                    OperatorHomeView(
                        organisation: user.organisation,
                        onNewParticipant: { isOnboarding = true },
                        onFindParticipant: { section = .participants }
                    )
                    .toolbar { AccountMenu(user: user, onSignOut: onSignOut) }
                }
            }
            // TODO: OP-02 search and OP-03 summary, once participants are stored.
            Tab("Participants", systemImage: "person.2", value: .participants) {
                NavigationStack {
                    ContentUnavailableView("No participants yet", systemImage: "person.2", description: Text("Add a new participant from Home."))
                        .navigationTitle("Participants")
                }
            }
            // TODO: OP-04 offline queue, once there is a backend to upload to.
            Tab("Queue", systemImage: "arrow.up.circle", value: .queue) {
                NavigationStack {
                    ContentUnavailableView("Nothing waiting to upload", systemImage: "checkmark.circle")
                        .navigationTitle("Queue")
                }
            }
        }
        // TODO: ask for Face ID or a passcode on hand-back, so participants can't open the operator's screens.
        .fullScreenCover(isPresented: $isOnboarding) {
            OnboardingFlowView { isOnboarding = false }
        }
    }
}

#Preview {
    OperatorView(user: User(firstName: "Sam", organisation: "Northfield Utilities", role: .operator), onSignOut: {})
}
