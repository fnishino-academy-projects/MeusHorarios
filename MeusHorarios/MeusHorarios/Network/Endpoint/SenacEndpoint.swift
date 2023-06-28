//
//  Endpoints.swift
//  MeusHorarios
//
//  Created by Nishi on 28/06/23.
//

import Foundation

enum SenacEndpoint {
    case cursos
    case horarios(curso: String)
}

extension SenacEndpoint: HTTPEndpoint {
    var host: String { return "sistemasparainternet.azurewebsites.net" }
    
    var path: String {
        switch self {
        case .cursos:
            return "/nasa/getCursos.php"
        case .horarios:
            return "/nasa/getHorarios.php"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .cursos, .horarios:
            return .get
        }
    }
    
    var query: [URLQueryItem]? {
        switch self {
        case .cursos:
            return nil
        case .horarios(curso: let curso):
            return [URLQueryItem(name: "id", value: curso)]
        }
    }
    
    var header: [String: String]? {
        switch self {
        case .cursos, .horarios:
            return nil
        }
    }
    
    var body: [String: String]? {
        switch self {
        case .cursos, .horarios:
            return nil
        }
    }
}
