import SwiftUI

struct ScanConsent {
    var agreesToScan = false
    var keepsScanFile = false
}

/// Onboarding step 4: required scan consent and the optional choice to keep the scan file.
struct ScanConsentView: View {
    @Binding var consent: ScanConsent
    let onContinue: () -> Void

    @State private var isShowingAlternative = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Badge(text: "STEP 4 OF 6")
                    ScreenTitle(text: "Your consent")
                }

                ConsentCard(badge: "REQUIRED", label: "Agree to 3D full-body scan", isOn: $consent.agreesToScan) {
                    Text("I agree to a 3D full-body scan. My body, face and foot measurements will be taken from this scan to size my PPE.")
                        .foregroundStyle(Color("Theme/textPrimary"))
                }
                ConsentCard(badge: "OPTIONAL", isMuted: true, label: "Keep my 3D scan file", isOn: $consent.keepsScanFile) {
                    Text("Keep my 3D scan file")
                        .font(.headline)
                        .foregroundStyle(Color("Theme/textPrimary"))
                    Text("If you say no, the file is deleted straight after measuring. Your measurements are kept either way.")
                        .font(.subheadline)
                        .foregroundStyle(Color("Theme/textSecondary"))
                }

                HStack(alignment: .top, spacing: 8) {
                    Symbol(name: "info.circle", font: .body, color: .accentColor)
                    Text("You can withdraw consent later in the app or by asking your PPE coordinator.")
                        .font(.subheadline)
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color("Theme/chip"), in: .rect(cornerRadius: 12))

                VStack(spacing: 4) {
                    PrimaryButton(title: "Continue to signature", action: onContinue)
                        .disabled(!consent.agreesToScan)
                    Button("I don't want to be scanned") { isShowingAlternative = true }
                        .font(.subheadline.weight(.medium))
                        .frame(minHeight: 44)
                }
                .padding(.top, 8)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .background(Color("Theme/background"))
        .navigationTitle("Scan Consent")
        .navigationBarTitleDisplayMode(.inline)
        // TODO: the design has no opt-out screen. This repeats section 4 of the PPE terms.
        .alert("You don't have to be scanned", isPresented: $isShowingAlternative) {
            Button("OK") {}
        } message: {
            Text("A site safety officer can measure you by hand at the central equipment depot instead, without penalty.")
        }
    }
}

private struct ConsentCard<Content: View>: View {
    let badge: LocalizedStringKey
    var isMuted = false
    let label: LocalizedStringKey
    @Binding var isOn: Bool
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Badge(text: badge, isMuted: isMuted)
                Spacer()
                Toggle(label, isOn: $isOn)
                    .labelsHidden()
                    .tint(.accentColor)
            }
            .frame(minHeight: 44)
            VStack(alignment: .leading, spacing: 4) { content }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: .rect(cornerRadius: 12))
        .shadow(color: .black.opacity(0.05), radius: 1, y: 1)
    }
}

#Preview {
    @Previewable @State var consent = ScanConsent()
    NavigationStack {
        ScanConsentView(consent: $consent, onContinue: {})
    }
}
