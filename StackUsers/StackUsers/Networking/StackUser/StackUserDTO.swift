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

struct StackUserDTO: Decodable {
    let userID: Int
    let name: String
    let profileImageURL: String? // In a real project, optional are confirmed against the API contract and with the backend team before finalising these types. I jsut using optional for home task now.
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
