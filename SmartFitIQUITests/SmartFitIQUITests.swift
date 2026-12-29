//
//  SmartFitIQUITests.swift
//  SmartFitIQUITests
//
//  Created by Taimoor Khan on 14/11/2026.
//

import XCTest

final class SmartFitIQUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // XCUIAutomation Documentation
        // https://developer.apple.com/documentation/xcuiautomation
    }

    @MainActor
    private func signIn(as address: String) -> XCUIApplication {
        let app = XCUIApplication()
        app.launch()

        let email = app.textFields["Work email"]
        XCTAssertTrue(email.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Send code"].isEnabled)
        email.tap()
        email.typeText(address)
        app.buttons["Send code"].tap()

        let code = app.textFields["6-digit code"]
        XCTAssertTrue(code.waitForExistence(timeout: 5))
        code.tap()
        code.typeText("123456")
        app.buttons["Sign in"].tap()
        return app
    }

    @MainActor
    func testEmployeeSeesOwnHomeAndSignsOut() throws {
        let app = signIn(as: "alex@company.com")
        XCTAssertTrue(app.staticTexts["No scan yet"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["New participant"].exists)

        app.buttons["Account"].tap()
        let signOut = app.buttons["Sign out"]
        XCTAssertTrue(signOut.waitForExistence(timeout: 5))
        signOut.tap()
        XCTAssertTrue(app.textFields["Work email"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testOperatorOnboardsParticipant() throws {
        let app = signIn(as: "operator@company.com")
        let newParticipant = app.buttons["New participant"]
        XCTAssertTrue(newParticipant.waitForExistence(timeout: 10))
        newParticipant.tap()

        let start = app.buttons["Get started"]
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()

        let name = app.textFields["Full name"]
        XCTAssertTrue(name.waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Continue"].isEnabled)
        name.tap()
        name.typeText("Alex Morgan")
        app.textFields["Employee ID"].tap()
        app.textFields["Employee ID"].typeText("EMP-84920")
        app.buttons["Continue"].tap()

        let terms = app.scrollViews["ppeTermsDocument"]
        XCTAssertTrue(terms.waitForExistence(timeout: 5))
        let agree = app.buttons["I have read and agree to the PPE terms"]
        XCTAssertFalse(agree.isEnabled)
        for _ in 0..<15 where !agree.isEnabled { terms.swipeUp() }
        agree.tap()
        app.buttons["Continue"].tap()

        XCTAssertTrue(app.navigationBars["Privacy Notice"].waitForExistence(timeout: 5))

        let fullNotice = app.buttons["Read the full privacy notice"]
        for _ in 0..<5 where !fullNotice.isHittable { app.swipeUp() }
        fullNotice.tap()
        XCTAssertEqual(fullNotice.value as? String, "Expanded")

        app.buttons["Continue"].tap()

        XCTAssertTrue(app.navigationBars["Scan Consent"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Continue to signature"].isEnabled)
        app.switches["Agree to 3D full-body scan"].tap()
        app.buttons["Continue to signature"].tap()

        XCTAssertTrue(app.navigationBars["Signature"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.textFields["Type your full name"].value as? String, "Alex Morgan")
        XCTAssertFalse(app.buttons["Submit"].isEnabled)
        let pad = app.descendants(matching: .any)["signaturePad"]
        pad.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.8))
            .press(forDuration: 0.1, thenDragTo: pad.coordinate(withNormalizedOffset: CGVector(dx: 0.7, dy: 0.4)))
        XCTAssertTrue(app.buttons["Submit"].isEnabled)
        app.buttons["Submit"].tap()
        XCTAssertTrue(app.staticTexts["Submitted"].waitForExistence(timeout: 5))
        app.buttons["Hand back to operator"].tap()
        XCTAssertTrue(newParticipant.wait(for: \.isHittable, toEqual: true, timeout: 5))
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
