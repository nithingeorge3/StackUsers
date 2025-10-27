//
//  StackUserRepository.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

protocol StackUserRepositoryType {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain]
}

final class StackUserRepository: StackUserRepositoryType {
    private let parser: ServiceParserType
    private let requestBuilder: RequestBuilderType
    
    init(
        parser: ServiceParserType,
        requestBuilder: RequestBuilderType
    ) {
        self.parser = parser
        self.requestBuilder = requestBuilder
    }
}

extension StackUserRepository {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain] {
        do {
            let endpoint = EndPoint.stackUsers(
                page: page,
                pageSize: pageSize
            )

            let request = requestBuilder.buildRequest(url: try endpoint.url())
            let (data, response) = try await URLSession.shared.data(for: request)

            let dto = try await parser.parse(
                data: data,
                response: response,
                type: StackUsersResponseDTO.self
            )

            return dto.users.map { StackUserDomain(from: $0) }
            
        } catch {
            print(error)
            throw NetworkError.responseError
        }
    }
}
