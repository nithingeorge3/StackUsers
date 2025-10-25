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
    let reputationText: String
    let profileImageURL: URL?
    var isFollowed: Bool
    let locationText: String?
    let gold: Int
    let silver: Int
    let bronze: Int
    let lastActiveText: String?
    
    init(
        id: Int,
        name: String,
        reputationText: String,
        profileImageURL: URL?,
        isFollowed: Bool,
        locationText: String?,
        gold: Int,
        silver: Int,
        bronze: Int,
        lastActiveText: String?
    ) {
        self.id = id
        self.name = name
        self.reputationText = reputationText
        self.profileImageURL = profileImageURL
        self.isFollowed = isFollowed
        self.locationText = locationText
        self.gold = gold
        self.silver = silver
        self.bronze = bronze
        self.lastActiveText = lastActiveText
    }
}
