//
//  ClientError.swift
//  Session
//
//  Created by Dylan  on 11/26/25.
//

import Foundation

public enum ClientError: Error, Equatable {
    case client(Int, Data)
    case server(Int, Data)
    case status(Int, Data)
}
