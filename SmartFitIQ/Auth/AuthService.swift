import Foundation

struct User {
    let firstName: String
    let organisation: String
}

/// The app's only entry point to the authentication backend.
// TODO: connect the real API. Debug builds accept any code; release builds refuse every sign-in.
struct AuthService {
    struct NotConfigured: Error {}

    /// The user from a saved session, or `nil` if they need to sign in.
    func currentUser() async -> User? {
        await simulateRequest()
        return nil
    }

    func sendCode(to email: WorkEmail) async throws {
        try requireDebugBuild()
        await simulateRequest()
    }

    func verify(code: String, for email: WorkEmail) async throws -> User {
        try requireDebugBuild()
        await simulateRequest()
        return User(firstName: "Alex", organisation: "Northfield Utilities")
    }

    private func simulateRequest() async {
        #if DEBUG
        try? await Task.sleep(for: .seconds(1))
        #endif
    }

    private func requireDebugBuild() throws {
        #if !DEBUG
        throw NotConfigured()
        #endif
    }
}
