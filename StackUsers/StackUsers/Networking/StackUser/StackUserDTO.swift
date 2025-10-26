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
    let badgeCounts: BadgeCountsDTO
    let profileImageURL: String?
    let location: String?
    let reputation: Int?
    
    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case name = "display_name"
        case badgeCounts = "badge_counts"
        case profileImageURL = "profile_image"
        case location
        case reputation
    }
}

struct BadgeCountsDTO: Codable {
    let bronze: Int
    let silver: Int
    let gold: Int
}

//struct StackUsersResponseDTO: Decodable {
//    let users: [StackUserDTO]
//    
//    enum Codingkeys: String, CodingKey {
//        case users = "items"
//    }
//}
//
//struct StackUserDTO: Codable {
//    let userID: Int
//    let name: String
//    let badgeCounts: BadgeCountsDTO
//    let profileImageURL: String?
//    let location: String?
//    let lastActiveText: String?
//    
//    enum Codingkeys: String, CodingKey {
//        case userID = "account_id"
//        case name = "display_name"
//        case badge = "badge_counts"
//        case profileImageURL = "profile_image"
//        case location
//        case lastActiveText = "last_activity_date"
//    }
//}
//
//struct BadgeCountsDTO: Codable {
//    let bronze: Int
//    let silver: Int
//    let gold: Int
//}
