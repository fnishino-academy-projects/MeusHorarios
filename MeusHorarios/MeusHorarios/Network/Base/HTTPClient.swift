//
//  HTTPService.swift
//  MeusHorarios
//
//  Created by Nishi on 23/06/23.
//

import Foundation

protocol HTTPClient {
    func sendRequest<T: Decodable>(endpoint: HTTPEndpoint, responseModel: T.Type) async -> Result<T, HTTPRequestError>
}

extension HTTPClient {
    func sendRequest<T: Decodable>(
        endpoint: HTTPEndpoint,
        responseModel: T.Type
    ) async -> Result<T, HTTPRequestError> {
        var urlComponents = URLComponents()
        urlComponents.scheme = endpoint.scheme
        urlComponents.host = endpoint.host
        urlComponents.path = endpoint.path
        urlComponents.queryItems = endpoint.query
        
        guard let url = urlComponents.url else {
            return .failure(.invalidURL)
        }
        
        print(url.absoluteString)
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.allHTTPHeaderFields = endpoint.header
        
        
        if let body = endpoint.body {
            request.httpBody = try? JSONSerialization.data(withJSONObject: body, options: [])
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let response = response as? HTTPURLResponse else {
                return .failure(.noResponse)
            }
            switch response.statusCode {
            case 200...299:
                guard let decodedResponse = try? JSONDecoder().decode(responseModel, from: data) else {
                    return .failure(.errorDecodingData)
                }
                return .success(decodedResponse)
            case 300 ... 399:
                return .failure(.multipleChoices)
            case 401:
                return .failure(.unauthorized)
            case 400 ... 499:
                return .failure(.badRequest)
            case 500 ... 599:
                return .failure(.serverError)
            default:
                return .failure(.unexpectedStatusCode)
            }
        } catch {
            return .failure(.unknownError)
        }
    }
}
