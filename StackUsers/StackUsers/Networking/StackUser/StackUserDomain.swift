//
//  StackUserDomain.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

struct StackUserDomain {
    let id: Int
    let name: String
    let profileImageURL: URL?
    let location: String?
    let reputation: Int
}

extension StackUserDomain {
    init(from dto: StackUserDTO) {
        self.init(
            id: dto.userID,
            name: dto.name,
            profileImageURL: dto.profileImageURL.flatMap(URL.init(string:)),
            location: dto.location,
            reputation: dto.reputation
        )
    }
}
