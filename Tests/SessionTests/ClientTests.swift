//
//  Test.swift
//  ComposableEndpoint
//
//  Created by Dylan  on 11/8/25.
//

@testable import Session
import Testing

struct Test {
    var session = MockNetworkSession()
    let client: HTTPClient

    init() {
        self.client = HTTPClient(session: session)
    }

    @Test func testSuccess() async throws {
        session.returnError = nil
        session.returnData = "Test response".data(using: .utf8)

        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host("www.mansdownindustries.com")
            Path("/pub")
        }
        let response = try await client.data(for: endpoint)

        #expect(response.data == session.returnData, "")
    }

    @Test func testFailure() async throws {
        session.returnData = nil
        session.returnError = .server(500, "1".data(using: .utf8)!)

        let endpoint = endpointBuilder {
            Method(.get)
            Scheme(.https)
            Host("www.mansdownindustries.com")
            Path("/pub")
        }

        await #expect(throws: ClientError.server(500, "1".data(using: .utf8)!)) {
            _ = try await client.data(for: endpoint)
        }
    }

    private func endpointBuilder(@EndpointBuilder _ builder: () -> Endpoint) -> Endpoint {
        builder()
    }

}
