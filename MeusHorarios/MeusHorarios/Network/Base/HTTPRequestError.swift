//
//  RequestError.swift
//  MeusHorarios
//
//  Created by Nishi on 28/06/23.
//

import Foundation

enum HTTPRequestError: Error {
    case multipleChoices
    case badRequest
    case serverError
    case errorDecodingData
    case invalidURL
    case unauthorized
    case unknownError
    case noResponse
    case unexpectedStatusCode
    case invalidQuery(String)
    
    var customMessage: String {
        switch self {
        case .errorDecodingData:
            return "Decode error"
        case .unauthorized:
            return "Session expired"
        default:
            return "Unknown error"
        }
    }
}
