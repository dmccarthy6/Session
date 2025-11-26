//
//  Query.swift
//  DylaNetworking
//
//  Created by Dylan  on 11/8/25.
//

import Foundation

public struct Query {
    public let name: String
    public let value: String?

    public init(name: String, value: String? = nil) {
        self.name = name
        self.value = value
    }

    public var item: URLQueryItem {
        URLQueryItem(name: name, value: value)
    }
}
