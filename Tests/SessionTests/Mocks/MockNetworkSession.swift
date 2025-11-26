//
//  MockNetworkSession.swift
//  ComposableEndpoint
//
//  Created by Dylan  on 11/8/25.
//

@testable import Session
import Foundation

final class MockNetworkSession: NetworkSession {
    var returnData: Data?
    var returnError: ClientError?
    var url: URL? = URL(string: "www.google.com")

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        if let returnError {
            throw returnError
        }

        let response = URLResponse(
            url: url ?? URL(string: "")!,
            mimeType: "",
            expectedContentLength: 0,
            textEncodingName: ""
        )

        if let returnData {
            return (returnData, response)
        } else {
            throw URLError(.badServerResponse)
        }
    }

    func data(from url: URL) async throws -> (Data, URLResponse) {
        if let returnError {
            throw returnError
        }

        let response = URLResponse(
            url: url,
            mimeType: "",
            expectedContentLength: 0,
            textEncodingName: ""
        )

        if let returnData {
            return (returnData, response)
        } else {
            throw URLError(.badServerResponse)
        }
    }
}
