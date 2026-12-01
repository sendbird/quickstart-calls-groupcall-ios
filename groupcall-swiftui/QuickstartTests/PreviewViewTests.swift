//
//  PreviewViewTests.swift
//  QuickstartTests
//
//  Copyright © 2026 Sendbird Inc. All rights reserved.
//

import XCTest
@testable import Quickstart

final class PreviewViewTests: XCTestCase {
    // If the user closes the preview while entering, the room is entered after the preview is gone,
    // so the user stays in the room, sending audio and video, without the room screen to leave it.

    func test_canClose_whileEntering_isFalse() {
        XCTAssertFalse(PreviewView.canClose(isEntering: true))
    }

    func test_canClose_beforeEntering_isTrue() {
        XCTAssertTrue(PreviewView.canClose(isEntering: false))
    }
}
