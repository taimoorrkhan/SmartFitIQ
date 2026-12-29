import SwiftUI

struct OnboardingFlowView: View {
    private enum Step: Hashable {
        case details, terms, privacyNotice, scanConsent, signature, receipt(submittedAt: Date)
    }

    @State private var path: [Step] = []
    // TODO: send to the backend once it exists. Kept in memory only for now.
    @State private var details = ProfileDetails()
    @State private var consent = ScanConsent()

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
                        ScanConsentView(consent: $consent) { path.append(.signature) }
                    case .signature:
                        SignatureView(
                            consent: consent,
                            fullName: $details.fullName,
                            onChangeTerms: { goBack(to: .terms) },
                            onChangePrivacy: { goBack(to: .privacyNotice) },
                            onChangeConsent: { goBack(to: .scanConsent) },
                            onSubmit: { path.append(.receipt(submittedAt: .now)) }
                        )
                    case .receipt(let submittedAt):
                        // TODO: build 02.07 Onboarding receipt (Figma node 7:86).
                        ContentUnavailableView(
                            "Submitted",
                            systemImage: "checkmark.circle",
                            description: Text(submittedAt, format: .dateTime)
                        )
                        .navigationBarBackButtonHidden()
                    }
                }
        }
    }

    private func goBack(to step: Step) {
        guard let index = path.firstIndex(of: step) else { return }
        path.removeSubrange((index + 1)...)
    }
}
