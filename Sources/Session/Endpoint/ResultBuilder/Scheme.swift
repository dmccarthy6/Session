//
//  Scheme.swift
//  DylaNetworking
//
//  Created by Dylan  on 11/8/25.
//

import Foundation

public enum HTTPScheme: String, Hashable, Sendable {
    case http
    case https
}

public struct Scheme {
    public let scheme: String

    public init(_ scheme: HTTPScheme) {
        self.scheme = scheme.rawValue
    }
}
