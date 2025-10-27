//
//  FollowRepository.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import Foundation

protocol FollowRepositoryType {
    func isFollowed(_ userID: Int) -> Bool
    func follow(_ userID: Int)
    func unfollow(_ userID: Int)
    func allFollowedIDs() -> Set<Int> // i am not using thsi methid now, just added. will remove dead code before production
}

final class FollowRepository: FollowRepositoryType {

    private let defaults: UserDefaults
    private let key: String
    private var cache: Set<Int>

    init(
         defaults: UserDefaults = .standard,
         key: String = "followedUserIDs")
    {
        self.defaults = defaults
        self.key = key
        self.cache = Set(defaults.array(forKey: key) as? [Int] ?? [])
    }

    func isFollowed(_ userID: Int) -> Bool {
        cache.contains(userID)
    }

    func follow(_ userID: Int) {
        let inserted = cache.insert(userID).inserted
        if inserted { persist() }
    }

    func unfollow(_ userID: Int) {
        if cache.remove(userID) != nil { persist() }
    }

    func allFollowedIDs() -> Set<Int> {
        cache
    }

    private func persist() {
        defaults.set(Array(cache), forKey: key)
    }
}
