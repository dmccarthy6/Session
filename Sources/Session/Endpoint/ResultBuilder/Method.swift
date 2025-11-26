//
//  Method.swift
//  DylaNetworking
//
//  Created by Dylan  on 11/8/25.
//

import Foundation

public enum HTTPMethod: String, Equatable, Sendable {
    case delete = "DELETE"
    case get = "GET"
    case patch = "PATCH"
    case post = "POST"
    case put = "PUT"
    case unknown
}

public struct Method {
    public let method: String

    public init(_ method: HTTPMethod) {
        self.method = method.rawValue
    }
}
