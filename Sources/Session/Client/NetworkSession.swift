//
//  NetworkSession.swift
//  DylaNetworking
//
//  Created by Dylan  on 10/28/25.
//

import Foundation

public protocol NetworkSession {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
    func data(from url: URL) async throws -> (Data, URLResponse)
}

extension URLSession: NetworkSession { }
