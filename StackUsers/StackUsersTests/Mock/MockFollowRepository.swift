//
//  MockFollowRepository.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import Foundation

@testable import StackUsers

final class MockFollowRepository: FollowRepositoryType {
    private(set) var set = Set<Int>()
    
    func isFollowed(_ id: Int) -> Bool {
        set.contains(id)
    }
    
    func follow(_ id: Int) {
        set.insert(id)
    }
    
    func unfollow(_ id: Int) {
        set.remove(id)
    }
    
    func allFollowedIDs() -> Set<Int> {
        set
    }
}
