//
//  NetworkError.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

@frozen
public enum NetworkError: Error {
    case invalidURL(message: String, debugInfo: String)
    case responseError
    case failedToDecode
    case unKnown
}

extension NetworkError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            "Invalid URL, pleas echeck the url and try again"
        case .responseError:
            "Failed to fetch data from server, please try again later"
        case .failedToDecode:
            "Failed to decode the data. Error"
        case .unKnown:
            "An Unknown occured"
        }
    }
}
