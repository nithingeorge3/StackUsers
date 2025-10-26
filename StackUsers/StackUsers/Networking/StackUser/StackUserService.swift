//
//  StackUserService.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

protocol StackUserServiceType: Sendable {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain]
}

final class StackUserService: StackUserServiceType, @unchecked Sendable {
    private let repository: StackUserRepositoryType
    
    init(repository: StackUserRepositoryType) {
        self.repository = repository
    }
    
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain] {
        let users = try await repository.fetchStackUsers(page: page, pageSize: pageSize)
        //add sort logic or bussiness logic here
        return users
    }
}
