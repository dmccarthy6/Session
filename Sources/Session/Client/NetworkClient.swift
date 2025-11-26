//
//  NetworkClient.swift
//  DylaNetworking
//
//  Created by Dylan  on 10/28/25.
//

import Foundation

public typealias NetworkResponse = (data: Data, response: URLResponse)

protocol NetworkClient {
    func data(for endpoint: Endpoint) async throws -> NetworkResponse
}
