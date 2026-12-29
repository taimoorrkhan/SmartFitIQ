import SwiftUI

/// Onboarding step 5: review the agreements, then sign and submit.
struct SignatureView: View {
    let consent: ScanConsent
    @Binding var fullName: String
    let onChangeTerms: () -> Void
    let onChangePrivacy: () -> Void
    let onChangeConsent: () -> Void
    let onSubmit: () -> Void

    @State private var strokes: [[CGPoint]] = []

    /// A tap alone leaves a one-point stroke, which doesn't count as a signature.
    private var canSubmit: Bool {
        strokes.contains { $0.count > 1 } && !fullName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Badge(text: "STEP 5 OF 6", hasDot: true)
                VStack(alignment: .leading, spacing: 4) {
                    ScreenTitle(text: "Sign to confirm")
                    Text("Review your selections below and add your signature to complete your profile.")
                        .font(.subheadline)
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
                agreements
                SignaturePad(strokes: $strokes)
                VStack(alignment: .leading, spacing: 6) {
                    InputField(label: "Type your full name", prompt: "e.g. Alex Morgan", text: $fullName)
                        .textContentType(.name)
                    Text("The date and time will be recorded when you submit.")
                        .font(.footnote)
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
                PrimaryButton(title: "Submit", action: onSubmit)
                    .disabled(!canSubmit)
            }
            .padding(16)
            .frame(maxWidth: 600)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background(Color("Theme/background"))
        .navigationTitle("Signature")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var agreements: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("YOUR AGREEMENTS")
                .font(.caption2.bold())
                .tracking(0.66)
                .foregroundStyle(Color("Theme/textSecondary"))
                .accessibilityAddTraits(.isHeader)
            AgreementRow(text: "PPE terms v2.1", onChange: onChangeTerms)
            AgreementRow(text: "Privacy notice v1.4", onChange: onChangePrivacy)
            AgreementRow(text: "Scan consent: \(answer(consent.agreesToScan))", isActive: consent.agreesToScan, onChange: onChangeConsent)
            AgreementRow(text: "Keep 3D file: \(answer(consent.keepsScanFile))", isActive: consent.keepsScanFile, onChange: onChangeConsent)
        }
        .padding(16)
        .background(.white, in: .rect(cornerRadius: 12))
        .shadow(color: Color("Theme/hero").opacity(0.08), radius: 6, y: 6)
    }

    private func answer(_ isYes: Bool) -> Text {
        Text(isYes ? "Yes" : "No").fontWeight(.medium)
    }
}

private struct AgreementRow: View {
    let text: LocalizedStringKey
    var isActive = true
    let onChange: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(isActive ? Color.accentColor : Color("Theme/textTertiary"))
                .frame(width: 6, height: 6)
            Text(text).foregroundStyle(Color("Theme/textPrimary"))
            Spacer()
            Button("Change", action: onChange)
                .fontWeight(.medium)
                .frame(minHeight: 44)
                .accessibilityLabel(Text("Change \(Text(text))"))
        }
        .font(.subheadline)
    }
}

#Preview {
    @Previewable @State var name = "Alex Morgan"
    NavigationStack {
        SignatureView(consent: ScanConsent(agreesToScan: true), fullName: $name, onChangeTerms: {}, onChangePrivacy: {}, onChangeConsent: {}, onSubmit: {})
    }
}
