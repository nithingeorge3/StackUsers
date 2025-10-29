//
//  FollowRepositoryTests.swift
//  StackUsersTests
//
//  Created by Nitin George on 25/10/2025.
//

import XCTest

@testable import StackUsers

final class FollowRepositoryTests: XCTestCase {
    private var defaults: UserDefaults!
    private let key = "tests_followedUserIDs"

    override func setUp() {
        super.setUp()
        defaults = UserDefaults(suiteName: key)!
        defaults.removePersistentDomain(forName: key)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: key)
        defaults = nil
        super.tearDown()
    }

    func test_persistsAcrossInstances() {
        let key = "followedUserIDs_v1"

        let repo: FollowRepositoryType = FollowRepository(
            defaults: defaults,
            key: key
        )
        repo.follow(1)
        repo.follow(2)
        XCTAssertEqual(repo.allFollowedIDs(), Set([1, 2]))
        XCTAssertTrue(repo.isFollowed(1))
        XCTAssertTrue(repo.isFollowed(2))

        // new instance, with same key and defaults checking if persisted values
        let repo2: FollowRepositoryType = FollowRepository(defaults: defaults, key: key)
        XCTAssertEqual(repo2.allFollowedIDs(), Set([1, 2]))
    }
}
