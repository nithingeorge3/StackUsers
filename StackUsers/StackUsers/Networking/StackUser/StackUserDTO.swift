//
//  StackUserDTO.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

struct StackUsersResponseDTO: Decodable {
    let users: [StackUserDTO]
    
    enum CodingKeys: String, CodingKey {
        case users = "items"
    }
}

struct StackUserDTO: Codable {
    let userID: Int
    let name: String
    let profileImageURL: String?
    let location: String?
    let reputation: Int
    
    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case name = "display_name"
        case profileImageURL = "profile_image"
        case location
        case reputation
    }
}
