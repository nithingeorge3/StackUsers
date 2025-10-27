//
//  MockStackUserRepository.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import Foundation

@testable import StackUsers

enum MockRepoMode {
    case success(file: String, bundle: Bundle)
    case empty
    case error(Error)
}

final class MockStackUserRepository: StackUserRepositoryType, @unchecked Sendable {
    private let mode: MockRepoMode
    private let parser: ServiceParserType
    private var stackUsers: [StackUserDomain] = []
    
    init(
        mode: MockRepoMode,
        parser: ServiceParserType = ServiceParser()
    ) {
        self.mode = mode
        self.parser = parser
    }
}

extension MockStackUserRepository {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain] {
        switch mode {
        case .empty:
            return []

        case .error(let error):
            throw error

        case .success(let file, let bundle):
            guard let url = bundle.url(forResource: file, withExtension: "json") else {
                throw NetworkError.responseError
            }
            let data = try Data(contentsOf: url)
            
            guard let resp = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw NetworkError.responseError
            }
            
            let dto = try await parser.parse(
                data: data,
                response: resp,
                type: StackUsersResponseDTO.self
            )
            
            return dto.users.map(StackUserDomain.init(from:))
        }
    }
}
