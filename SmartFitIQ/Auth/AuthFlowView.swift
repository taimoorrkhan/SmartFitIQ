import SwiftUI

/// Sign in with a work email, then confirm the emailed code.
struct AuthFlowView: View {
    let auth: AuthService
    let onSignedIn: (User) -> Void

    @State private var path: [WorkEmail] = []

    var body: some View {
        NavigationStack(path: $path) {
            SignInView(auth: auth) { path.append($0) }
                .navigationDestination(for: WorkEmail.self) { email in
                    VerifyCodeView(auth: auth, email: email, onVerified: onSignedIn)
                }
        }
    }
}
