//
//  EndpointBuilder.swift
//  DylaNetworking
//
//  Created by Dylan  on 11/4/25.
//

import SwiftUI

@resultBuilder
public struct EndpointBuilder {
    public static func buildBlock() -> Endpoint {
        Endpoint()
    }

    public static func buildBlock(_ components: Endpoint...) -> Endpoint {
        components.reduce(Endpoint(), +)
    }

    public static func buildEither(first component: Endpoint) -> Endpoint {
        component
    }

    public static func buildEither(second component: Endpoint) -> Endpoint {
        component
    }

    public static func buildOptional(_ component: Endpoint?) -> Endpoint {
        component ?? Endpoint()
    }
}

// MARK: - Build Expressions

extension EndpointBuilder {
    public static func buildExpression(_ expression: Endpoint) -> Endpoint {
        expression
    }
    
    public static func buildExpression(_ expression: Method) -> Endpoint {
        Endpoint(method: HTTPMethod(rawValue: expression.method) ?? .unknown)
    }

    public static func buildExpression(_ expression: Scheme) -> Endpoint {
        Endpoint(scheme: expression.scheme)
    }

    public static func buildExpression(_ expression: Host) -> Endpoint {
        Endpoint(host: expression.host)
    }

    public static func buildExpression(_ expression: Path) -> Endpoint {
        Endpoint(path: expression.path)
    }

    public static func buildExpression(_ expression: Query) -> Endpoint {
        Endpoint(queryItems: [expression.item])
    }

    public static func buildExpression(_ expression: Header) -> Endpoint {
        Endpoint(headers: [expression.header])
    }

    public static func buildExpression(_ expression: Body) -> Endpoint {
        Endpoint(body: expression.data)
    }
}
