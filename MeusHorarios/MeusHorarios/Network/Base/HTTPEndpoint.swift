//
//  Endpoint.swift
//  MeusHorarios
//
//  Created by Nishi on 27/06/23.
//

import Foundation

protocol HTTPEndpoint {
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var query: [URLQueryItem]? { get }
    var header: [String: String]? { get }
    var body: [String: String]? { get }
}

extension HTTPEndpoint {
    var scheme: String {
        return "https"
    }
}
