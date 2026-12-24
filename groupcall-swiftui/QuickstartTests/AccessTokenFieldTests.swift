//
//  AccessTokenFieldTests.swift
//  QuickstartTests
//
//  Copyright © 2026 Sendbird Inc. All rights reserved.
//

import SwiftUI
import XCTest
@testable import Quickstart

/// Checks that the sign-in screens of both samples hide the access token.
@MainActor
final class AccessTokenFieldTests: XCTestCase {
    private let placeholder = "Access token (optional)"

    func test_signInView_hidesOnlyAccessToken() throws {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = UIHostingController(rootView: SignInView())
        window.isHidden = false
        defer { window.isHidden = true }
        window.layoutIfNeeded()

        let fields = textFields(in: window)

        XCTAssertEqual(fields.count, 3)
        XCTAssertEqual(fields.filter(\.isSecureTextEntry).map(\.placeholder), [placeholder])
    }

    /// The UIKit sample has no test target, so this reads its storyboard from the repository.
    func test_uikitSignInStoryboard_hidesAccessToken() throws {
        let storyboard = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .appendingPathComponent("../../groupcall-uikit/Quickstart/View/Base.lproj/Main.storyboard")
            .standardizedFileURL
        guard FileManager.default.fileExists(atPath: storyboard.path) else {
            throw XCTSkip("The UIKit sample is not available at \(storyboard.path).")
        }
        let finder = SecureFieldFinder(placeholder: placeholder)
        let parser = XMLParser(data: try Data(contentsOf: storyboard))
        parser.delegate = finder

        XCTAssertTrue(parser.parse())
        XCTAssertEqual(finder.results, [true])
    }

    private func textFields(in view: UIView) -> [UITextField] {
        view.subviews.flatMap { subview in
            (subview as? UITextField).map { [$0] } ?? textFields(in: subview)
        }
    }
}

/// Collects whether each text field with `placeholder` in a storyboard has secure text entry.
private final class SecureFieldFinder: NSObject, XMLParserDelegate {
    private(set) var results: [Bool] = []
    private let placeholder: String
    private var isInField = false

    init(placeholder: String) {
        self.placeholder = placeholder
    }

    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes: [String: String] = [:]) {
        if elementName == "textField", attributes["placeholder"] == placeholder {
            isInField = true
            results.append(false)
        } else if isInField, elementName == "textInputTraits", attributes["secureTextEntry"] == "YES" {
            results[results.count - 1] = true
        }
    }

    func parser(_ parser: XMLParser, didEndElement elementName: String, namespaceURI: String?, qualifiedName qName: String?) {
        if elementName == "textField" { isInField = false }
    }
}
