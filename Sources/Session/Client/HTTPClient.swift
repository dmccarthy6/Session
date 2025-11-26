//
//  HTTPClient.swift
//  DylaNetworking
//
//  Created by Dylan  on 10/28/25.
//

import Foundation

public struct HTTPClient: NetworkClient {
    private let clientErrorCodes = (400...499)
    private let serverErrorCodes = (500...599)
    private let successCodes = (200...299)

    let urlSession: any NetworkSession

    public init(session: any NetworkSession) {
        self.urlSession = session
    }

    public init(configuration: URLSessionConfiguration) {
        self.urlSession = URLSession(configuration: configuration)
    }

    public func data(for endpoint: Endpoint) async throws -> NetworkResponse {
        let (data, urlResponse) = try await urlSession.data(for: endpoint.urlRequest)

        if let httpResponse = urlResponse as? HTTPURLResponse {
            try handle(statusCode: httpResponse.statusCode, data: data)
        }

        return (data, urlResponse)
    }

    private func handle(statusCode: Int, data: Data) throws(ClientError) {
        if !clientErrorCodes.contains(statusCode) {
            throw .client(statusCode, data)
        } else if !serverErrorCodes.contains(statusCode) {
            throw .server(statusCode, data)
        } else if !successCodes.contains(statusCode) {
            // situations where endpoints return 200 response with
            // errors in data.
            throw .status(statusCode, data)
        }
    }
}
