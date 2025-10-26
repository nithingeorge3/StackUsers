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
    let gold: Int
    let silver: Int
    let bronze: Int
    
    init(
        id: Int,
        name: String,
        profileImageURL: URL?,
        isFollowed: Bool,
        location: String?,
        gold: Int,
        silver: Int,
        bronze: Int
    ) {
        self.id = id
        self.name = name
        self.profileImageURL = profileImageURL
        self.isFollowed = isFollowed
        self.location = location
        self.gold = gold
        self.silver = silver
        self.bronze = bronze
    }
}

extension StackUser {
    init(from user: StackUserDomain) {
        self.id = user.id
        self.name = user.name
        self.profileImageURL = user.profileImageURL
        self.location = user.location
        self.gold = user.gold
        self.silver = user.silver
        self.bronze = user.bronze
    }
        
}
