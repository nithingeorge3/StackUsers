//
//  ReputationFormatterTests.swift
//  StackUsersTests
//
//  Created by Nitin George on 25/10/2025.
//

import XCTest

@testable import StackUsers

final class ReputationFormatterTests: XCTestCase {

    override func setUp() {
        super.setUp()
    }
    
    override func tearDown() {
        super.tearDown()
    }
    
    func test_formatsThousandsAndMillions() {
        XCTAssertEqual(ReputationFormatter.short(999), "999")
        XCTAssertEqual(ReputationFormatter.short(1_000_000), "1M")
    }

    func test_trimsTrailingZero() {
        XCTAssertEqual(ReputationFormatter.short(2_500_000), "2.5M")
        XCTAssertEqual(ReputationFormatter.short(3_000_000), "3M")
    }

    func test_negativeValues() {
        XCTAssertEqual(ReputationFormatter.short(-1_500), "-1.5k")
        XCTAssertNotEqual(ReputationFormatter.short(-12), ReputationFormatter.short(12))
    }
}
