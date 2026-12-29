import SwiftUI

/// Confirms the one-time code sent to `email`.
struct VerifyCodeView: View {
    let auth: AuthService
    let email: WorkEmail
    let onVerified: (User) -> Void

    private static let resendDelay: TimeInterval = 45

    @Environment(\.dismiss) private var dismiss
    @State private var code = ""
    @State private var errorMessage: LocalizedStringKey?
    @State private var resendAvailableAt = Date.now + Self.resendDelay

    var body: some View {
        AuthPanel {
            VStack(alignment: .leading, spacing: 8) {
                ScreenTitle(text: "Check your email")
                Text("We sent a 6-digit code to")
                    .foregroundStyle(Color("Theme/textSecondary"))
                // Stacks when a long address or large text doesn't fit on one line.
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) { recipient }
                    VStack(alignment: .leading) { recipient }
                }
            }

            CodeField(code: $code)
            if let errorMessage {
                Text(errorMessage).font(.footnote).foregroundStyle(.red)
            }

            VStack(spacing: 12) {
                PrimaryButton(title: "Sign in", action: verify)
                    .disabled(code.count < OneTimeCode.length)
                resendRow
                Text("The code expires in 10 minutes.")
                    .font(.footnote)
                    .foregroundStyle(Color("Theme/textSecondary"))
            }
            .frame(maxWidth: .infinity)
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder private var recipient: some View {
        Text(email.masked)
            .fontWeight(.medium)
            .foregroundStyle(Color("Theme/textPrimary"))
        Button { dismiss() } label: {
            Text("Change email").fontWeight(.medium).underline()
        }
        .frame(minHeight: 44)
    }

    private var resendRow: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            let remaining = max(0, Int(resendAvailableAt.timeIntervalSince(context.date).rounded(.up)))
            HStack(spacing: 8) {
                Button("Resend code") { Task { await resend() } }
                    .fontWeight(.medium)
                    .disabled(remaining > 0)
                if remaining > 0 {
                    Text("Resend in \(Duration.seconds(remaining).formatted(.time(pattern: .minuteSecond)))")
                        .monospacedDigit()
                        .foregroundStyle(Color("Theme/textSecondary"))
                }
            }
            .font(.subheadline)
            .frame(minHeight: 44)
        }
    }

    private func verify() async {
        errorMessage = nil
        do {
            onVerified(try await auth.verify(code: code, for: email))
        } catch {
            code = ""
            errorMessage = "We couldn't verify that code. Please try again."
        }
    }

    private func resend() async {
        errorMessage = nil
        // Restart the countdown first so a second tap can't send another code.
        resendAvailableAt = .now + Self.resendDelay
        do {
            try await auth.sendCode(to: email)
        } catch {
            resendAvailableAt = .now
            errorMessage = "We couldn't send the code. Please try again."
        }
    }
}

#Preview {
    if let email = WorkEmail("alex@company.com") {
        VerifyCodeView(auth: AuthService(), email: email, onVerified: { _ in })
    }
}
