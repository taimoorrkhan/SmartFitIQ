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
    func testDiagnose() throws {
        continueAfterFailure = true
        let app = XCUIApplication()
        app.launch()
        for wait in [0, 2, 4, 8] {
            Thread.sleep(forTimeInterval: Double(wait))
            let image = app.screenshot().image
            let size = CGSize(width: 160, height: 160 * image.size.height / image.size.width)
            let format = UIGraphicsImageRendererFormat()
            format.scale = 1
            let small = UIGraphicsImageRenderer(size: size, format: format).jpegData(withCompressionQuality: 0.5) { _ in
                image.draw(in: CGRect(origin: .zero, size: size))
            }
            XCTFail("DIAGIMG \(wait) \(small.base64EncodedString())")
            let tree = app.debugDescription.replacingOccurrences(of: "\n", with: " ~ ")
            XCTFail("DIAGTREE \(wait) state=\(app.state.rawValue) \(tree.prefix(6000))")
        }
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
    func testSignInAndOnboarding() throws {
        let app = XCUIApplication()
        app.launch()

        let email = app.textFields["Work email"]
        XCTAssertTrue(email.waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["Send code"].isEnabled)
        email.tap()
        email.typeText("alex@company.com")
        app.buttons["Send code"].tap()

        let code = app.textFields["6-digit code"]
        XCTAssertTrue(code.waitForExistence(timeout: 5))
        code.tap()
        code.typeText("123456")
        app.buttons["Sign in"].tap()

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
        XCTAssertTrue(app.staticTexts["Scan consent"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
