//
//  StackUserServiceFactory.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

protocol StackUserServiceFactoryType {
    static func make() -> StackUserServiceType
}

class StackUserServiceFactory: StackUserServiceFactoryType, @unchecked Sendable {
    
    let parser: ServiceParserType = ServiceParser()
    let requestBuilder: RequestBuilderType = RequestBuilder()
    
    static func make() -> StackUserServiceType {
        let userRepository = StackUserRepository(
            parser: ServiceParser(),
            requestBuilder: RequestBuilder()
        )
        
        return StackUserService(repository: userRepository)
    }
}
