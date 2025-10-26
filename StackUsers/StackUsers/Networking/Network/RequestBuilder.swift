//
//  RequestBuilder.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

protocol RequestBuilderType: Sendable {
    func buildRequest(url: URL) -> URLRequest
}

final class RequestBuilder: RequestBuilderType {
    func buildRequest(url: URL) -> URLRequest {
        var request = URLRequest(url: url)
        print(url)
        request.httpMethod = "GET"
        request.addValue("application/json",
                         forHTTPHeaderField: "Content-Type")
        return request
    }
}

