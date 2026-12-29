import Foundation

nonisolated struct ProfileDetails {
    enum Gender: CaseIterable {
        case female, male, preferNotToSay
    }

    var fullName = ""
    var employeeID = ""
    var department = ""
    var jobRole = ""
    var gender: Gender?

    /// Whether the required fields are filled in.
    var isComplete: Bool {
        [fullName, employeeID].allSatisfy { !$0.trimmingCharacters(in: .whitespaces).isEmpty }
    }
}
