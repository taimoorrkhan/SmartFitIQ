import SwiftUI

/// Collects the work email and requests a one-time code.
struct SignInView: View {
    let auth: AuthService
    let onCodeSent: (WorkEmail) -> Void

    @State private var input = ""
    @State private var errorMessage: LocalizedStringKey?
    @State private var isShowingPrivacyNotice = false

    var body: some View {
        AuthPanel {
            VStack(alignment: .leading, spacing: 16) {
                BrandMark()
                VStack(alignment: .leading, spacing: 6) {
                    ScreenTitle(text: "Sign in")
                    Text("We'll email you a 6-digit code.")
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
            }

            VStack(alignment: .leading, spacing: 20) {
                InputField(label: "Work email", prompt: "name@company.com", text: $input)
                    .keyboardType(.emailAddress)
                    .textContentType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                if let errorMessage {
                    Text(errorMessage).font(.footnote).foregroundStyle(.red)
                }
                PrimaryButton(title: "Send code", action: sendCode)
                    .disabled(WorkEmail(input) == nil)
            }

            Button("Privacy notice") { isShowingPrivacyNotice = true }
                .fontWeight(.medium)
                .frame(maxWidth: .infinity, minHeight: 44)
        }
        .toolbarVisibility(.hidden, for: .navigationBar)
        .sheet(isPresented: $isShowingPrivacyNotice) { privacyNotice }
    }

    private var privacyNotice: some View {
        NavigationStack {
            PrivacyNoticeView()
                .toolbar {
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Done") { isShowingPrivacyNotice = false }
                    }
                }
        }
        .preferredColorScheme(.light)
    }

    private func sendCode() async {
        guard let email = WorkEmail(input) else { return }
        errorMessage = nil
        do {
            try await auth.sendCode(to: email)
            onCodeSent(email)
        } catch {
            errorMessage = "We couldn't send the code. Please try again."
        }
    }
}

#Preview {
    SignInView(auth: AuthService(), onCodeSent: { _ in })
}
