//
//  Test.swift
//  DylaNetworking
//
//  Created by Dylan  on 11/8/25.
//

@testable import Session
import Foundation
import Testing

struct ComposableEndpointTestSuite {
    let host = "www.endpoint.com"
    let path = "/api/v1/mypath"

    @Test func testModifyingExistingEndpoint() async throws {
        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host(host)
            Path(path)
        }

        let updatedEndpoint = endpointBuilder {
            endpoint
            Method(.put)
            Scheme(.http)
            Host("www.google.com")
            Path("/v2/path")
        }

        #expect(endpoint.method == .get, "Expected a method of get")
        #expect(updatedEndpoint.method == .put, "Expected a method of put")
        #expect(endpoint.scheme == "https", "Expected a scheme of https")
        #expect(updatedEndpoint.scheme == "http", "Expected a method of http")

        #expect(endpoint.host == host, "Expected a host of \(host)")
        #expect(updatedEndpoint.host == "www.google.com", "Expected a host of www.google.com")
        #expect(endpoint.path == path, "Expected a path of \(path)")
        #expect(updatedEndpoint.path == "/v2/path", "Expected a path of - /v2/path")
    }

    @Test func testUpdatingEndpointQueriesAndHeaders() async throws {
        let userId = "1234567890"

        let initialEndpoint = endpointBuilder {
            Header((field: "Authorization", value: "bearer-12345"))
            Query(name: "page", value: String(2))
        }

        let updatedEndpoint = endpointBuilder {
            initialEndpoint
            Header((field: "ContentType", value: "json"))
            Query(name: "userId", value: userId)
        }

        #expect(initialEndpoint.headers.first!.field == "Authorization", "Expected an auth header")
        #expect(initialEndpoint.headers.first!.value == "bearer-12345", "Expected a header value of bearer-12345")
        #expect(initialEndpoint.queryItems.first!.name == "page", "Expected a page query")
        #expect(initialEndpoint.queryItems.first!.value == String(2), "Expected a page of 2")

        #expect(updatedEndpoint.headers[1].field == "ContentType", "Expected an content type header")
        #expect(updatedEndpoint.headers[1].value == "json", "Expected a header value of json")
        #expect(updatedEndpoint.queryItems[1].name == "userId", "Expected a page query")
        #expect(updatedEndpoint.queryItems[1].value == userId, "Expected a page of 2")
    }

    @Test func testValidEndpointURL() async throws {
        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host(host)
            Path(path)
        }

        let url = try endpoint.url

        #expect(url.path() == path, "Expected a valid url with path \(path)")
        #expect(url.host() == host, "Expected a valid url with host \(host)")
        #expect(url.scheme == "https", "Expected a valid url with scheme https")
    }

    @Test func testInvalidEndpointURL() async throws {
        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.http)
            Host(host)
            Path("path")
        }

        #expect(throws: EndpointError.invalidURL, "Path is missing leading /") {
            try endpoint.url
        }
    }

    @Test func testURLComponents() async throws {
        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host(host)
            Path(path)
            Query(name: "page", value: String(1))
        }

        #expect(endpoint.components.scheme == "https", "Expected")
        #expect(endpoint.components.host == host, "Expected")
        #expect(endpoint.components.path == path, "Expected")
        #expect(endpoint.components.queryItems?.first == URLQueryItem(name: "page", value: String(1)), "Expected")
    }

    @Test func testURLRequest() async throws {
        let headerField = "Authorization"
        let headerValue = "bearer-123"

        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host(host)
            Path(path)
            Header((field: headerField, value: headerValue))
        }

        let urlRequest = try endpoint.urlRequest

        #expect(urlRequest.httpMethod == "GET", "Ex")
        #expect(urlRequest.allHTTPHeaderFields?.first!.key == headerField, "Expected a header field of \(headerField)")
        #expect(urlRequest.allHTTPHeaderFields?.first!.value == headerValue, "Expected a header value of \(headerValue)")
    }

    private func endpointBuilder(@EndpointBuilder _ build: () -> Endpoint) -> Endpoint {
        build()
    }
}
