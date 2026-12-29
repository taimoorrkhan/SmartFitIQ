//
//  SmartFitIQTests.swift
//  SmartFitIQTests
//
//  Created by Taimoor Khan on 14/11/2026.
//

import Testing
@testable import SmartFitIQ

struct SmartFitIQTests {

    @Test(arguments: ["alex@company.com", " a.b+c@mail.company.co.uk\n"])
    func acceptsValidEmail(_ input: String) {
        #expect(WorkEmail(input) != nil)
    }

    @Test(arguments: ["", "alex", "alex@", "@company.com", "alex@company", "alex@company.", "a b@company.com", "a@b@company.com"])
    func rejectsInvalidEmail(_ input: String) {
        #expect(WorkEmail(input) == nil)
    }

    @Test func masksEmail() {
        #expect(WorkEmail("alex@company.com")?.masked == "a••••@company.com")
    }

    @Test(arguments: [("123 456", "123456"), ("1234567", "123456"), ("12a٣4", "124"), ("3\u{FE0F}\u{20E3}4", "4"), ("", "")])
    func sanitizesCode(input: String, expected: String) {
        #expect(OneTimeCode.sanitize(input) == expected)
    }

    @Test func profileNeedsNameAndEmployeeID() {
        var details = ProfileDetails()
        details.fullName = "Alex Morgan"
        details.employeeID = "  "
        #expect(!details.isComplete)
        details.employeeID = "EMP-84920"
        #expect(details.isComplete)
    }

}
