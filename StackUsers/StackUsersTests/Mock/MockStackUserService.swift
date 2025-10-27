//
//  MockStackUserService.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import Foundation

@testable import StackUsers

final class MockStackUserService: StackUserServiceType, @unchecked Sendable {
    private let repository: StackUserRepositoryType
    
    init(repository: StackUserRepositoryType) {
        self.repository = repository
    }
}

extension MockStackUserService {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain] {
        try await repository.fetchStackUsers(page: page, pageSize: pageSize)
    }
}
