//
//  Endpoint.swift
//  DylaNetworking
//
//  Created by Dylan  on 10/28/25.
//

import Foundation
import SwiftUI

public struct Endpoint: Sendable {
    public var method: HTTPMethod
    public var scheme: String
    public var host: String
    public var path: String
    public var headers: [HTTPHeader]
    public var body: Data?
    public var queryItems: [URLQueryItem]

    public init(
        method: HTTPMethod = .unknown,
        scheme: String = "",
        host: String = "",
        path: String = "",
        headers: [HTTPHeader] = [],
        body: Data? = nil,
        queryItems: [URLQueryItem] = []
    ) {
        self.method = method
        self.scheme = scheme
        self.host = host
        self.path = path
        self.headers = headers
        self.body = body
        self.queryItems = queryItems
    }
}

extension Endpoint {
    public var components: URLComponents {
        var components = URLComponents()
        components.scheme = scheme
        components.host = host
        components.path = path
        components.queryItems = queryItems
        return components
    }

    public var url: URL {
        get throws {
            let components = components
            guard let url = components.url else {
                throw EndpointError.invalidURL
            }
            return url
        }
    }

    public var urlRequest: URLRequest {
        get throws {
            let url = try url
            var request = URLRequest(url: url)
            headers.forEach { header in
                request.setValue(header.value, forHTTPHeaderField: header.field)
            }
            return request
        }
    }
}

extension Endpoint {
    static func + (lhs: Endpoint, rhs: Endpoint) -> Endpoint {
        Endpoint(
            method: rhs.method != .unknown ? rhs.method : lhs.method,
            scheme: rhs.scheme != "" ? rhs.scheme : lhs.scheme,
            host: rhs.host != "" ? rhs.host : lhs.host,
            path: rhs.path != "" ? rhs.path : lhs.path,
            headers: lhs.headers + rhs.headers,
            body: rhs.body != nil ? rhs.body : lhs.body,
            queryItems: lhs.queryItems + rhs.queryItems
        )
    }
}
