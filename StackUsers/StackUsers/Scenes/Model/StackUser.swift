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
    let avatarURL: URL?
    let isFollowed: Bool
    
    init(id: Int, name: String, reputationText: String, avatarURL: URL?, isFollowed: Bool) {
        self.id = id
        self.name = name
        self.reputationText = reputationText
        self.avatarURL = avatarURL
        self.isFollowed = isFollowed
    }
}
