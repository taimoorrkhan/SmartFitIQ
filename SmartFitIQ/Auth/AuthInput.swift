import Foundation

/// An email address that has passed a basic format check. The server decides whether it is real.
nonisolated struct WorkEmail: Hashable {
    let address: String

    init?(_ input: String) {
        let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.wholeMatch(of: #/[^\s@]+@[^\s@.]+(\.[^\s@.]+)+/#) != nil else { return nil }
        address = trimmed
    }

    /// For display, e.g. `a••••@company.com`. The dot count is fixed so it doesn't reveal the length.
    var masked: String {
        "\(address.prefix(1))••••\(address.drop { $0 != "@" })"
    }
}

nonisolated enum OneTimeCode {
    static let length = 6

    /// Keeps only the first six ASCII digits, so pasted text like "123 456" works.
    static func sanitize(_ input: String) -> String {
        String(input.filter { $0.isASCII && $0.isNumber }.prefix(length))
    }
}
