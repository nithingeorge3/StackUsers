//
//  StackUser.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import Foundation

struct StackUser: Hashable {
    let id: Int
    let name: String
    let profileImageURL: URL?
    var isFollowed: Bool = false
    let location: String?
    let reputation: String
    
    init(
        id: Int,
        name: String,
        profileImageURL: URL?,
        isFollowed: Bool,
        location: String?,
        reputation: String
    ) {
        self.id = id
        self.name = name
        self.profileImageURL = profileImageURL
        self.isFollowed = isFollowed
        self.location = location
        self.reputation = reputation
    }
}
