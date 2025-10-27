//
//  MockStackUserRepository.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import Foundation

@testable import StackUsers

final class MockStackUserRepository: StackUserRepositoryType, @unchecked Sendable {
    private let bundle: Bundle
    private let fileName: String
    private let parser: ServiceParserType
    private var stackUsers: [StackUserDomain] = []
    
    init(
        bundle: Bundle = .main,
        fileName: String,
        parser: ServiceParserType = ServiceParser()
    ) {
        self.bundle = bundle
        self.fileName = fileName
        self.parser = parser
    }
}

extension MockStackUserRepository {
    func fetchStackUsers(page: Int, pageSize: Int) async throws -> [StackUserDomain] {
        print(fileName)//printing StackUsers. whcih added in StackUsersTests
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            throw NetworkError.responseError
        }
        
        do {
            let data = try Data(contentsOf: url)
            
            guard let mockResponse = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw NetworkError.responseError
            }
            
            let dtos = try await parser.parse(data: data, response: mockResponse, type: StackUsersResponseDTO.self)
            
            let usersDomains = dtos.users.map { StackUserDomain(from: $0) }

            return usersDomains
        }
        catch {
            throw NetworkError.failedToDecode
        }
    }
}

extension MockStackUserRepository {
    private func mockUrl(_ name: String, ext: String = "json") -> URL {
        let testBundle = Bundle(for: type(of: self))
        guard let url = testBundle.url(forResource: name, withExtension: ext) else {
            fatalError("Missing fixture \(name).\(ext)")
        }
        return url
    }

}
