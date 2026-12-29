import SwiftUI

struct OnboardingFlowView: View {
    private enum Step {
        case details, terms, privacyNotice, scanConsent
    }

    @State private var path: [Step] = []
    // TODO: send to the backend once it exists. Kept in memory only for now.
    @State private var details = ProfileDetails()

    var body: some View {
        NavigationStack(path: $path) {
            OnboardingOverviewView { path.append(.details) }
                .navigationDestination(for: Step.self) { step in
                    switch step {
                    case .details:
                        ProfileDetailsView(details: $details) { path.append(.terms) }
                    case .terms:
                        PPETermsView { path.append(.privacyNotice) }
                    case .privacyNotice:
                        PrivacyNoticeView { path.append(.scanConsent) }
                    case .scanConsent:
                        // TODO: build 02.05 Scan consent (Figma node 3:749).
                        ContentUnavailableView("Scan consent", systemImage: "checkmark.shield")
                    }
                }
        }
    }
}
