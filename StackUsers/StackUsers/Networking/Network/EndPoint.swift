//
//  EndPoint.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

enum ResponseOrder: String {
    case asc
    case desc
}

enum SortType: String {
    case reputation
}

enum EndPoint: Sendable {
    case stackUsers(page: Int, pageSize: Int,
                    order: ResponseOrder = .desc,
                    sort: SortType = .reputation,
                    site: String = "stackoverflow",
                    apiVersion: String = "2.2") // ToDo: later readit from config file
}

protocol URLBuilder {
    var baseHost: String { get }
    var path: String { get }
    func url() throws -> URL
}

extension EndPoint: URLBuilder {
    var baseHost: String {
        "api.stackexchange.com"
    }

    var path: String {
        switch self {
        case .stackUsers(_, _, _, _, _, let apiVersion):
            return "/\(apiVersion)/users"
        }
    }

    //https://api.stackexchange.com/2.2/users?page=1&pagesize=20&order=desc&sort=reputation&site=stackoverflow
    
    func url() throws -> URL {
        var components = URLComponents()
        components.scheme = "https"
        components.host = baseHost

        switch self {
        case let .stackUsers(page, pageSize, order, sort, site, _):
            components.path = path
            components.queryItems = [
                .init(name: "page", value: String(page)),
                .init(name: "pagesize", value: String(pageSize)),
                .init(name: "order", value: order.rawValue),
                .init(name: "sort", value: sort.rawValue),
                .init(name: "site", value: site)
            ]
        }

        guard let url = components.url else {
            throw NetworkError.invalidURL(
                message: "Failed to construct URL for \(self)",
                debugInfo: "components=\(components)"
            )
        }
        return url
    }
}
