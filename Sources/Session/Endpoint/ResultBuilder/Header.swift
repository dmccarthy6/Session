//
//  Header.swift
//  DylaNetworking
//
//  Created by Dylan  on 10/28/25.
//

import Foundation

public typealias HTTPHeader = (field: String, value: String)

public struct Header {
    public let field: String
    public let value: String

    public init(_ header: HTTPHeader) {
        self.field = header.field
        self.value = header.value
    }

    var header: HTTPHeader {
        (field: self.field, value: self.value)
    }
}
