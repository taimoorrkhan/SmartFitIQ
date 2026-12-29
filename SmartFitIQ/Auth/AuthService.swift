import Foundation

struct User {
    enum Role { case `operator`, employee }

    let firstName: String
    let organisation: String
    let role: Role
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
        // Dummy accounts: an address starting with "operator" is an operator, any other an employee.
        return email.address.lowercased().hasPrefix("operator")
            ? User(firstName: "Sam", organisation: "Northfield Utilities", role: .operator)
            : User(firstName: "Alex", organisation: "Northfield Utilities", role: .employee)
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
