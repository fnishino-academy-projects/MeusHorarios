//
//  HorarioService.swift
//  MeusHorarios
//
//  Created by Nishi on 28/06/23.
//

import Foundation

protocol SenacServiceBase {
    func getCursos() async -> Result<Cursos, HTTPRequestError>
    func getAulas(curso: String) async -> Result<Aulas, HTTPRequestError>
}

struct SenacService: HTTPClient, SenacServiceBase {
    func getCursos() async -> Result<Cursos, HTTPRequestError> {
        return await sendRequest(endpoint: SenacEndpoint.cursos, responseModel: Cursos.self)
    }
    
    func getAulas(curso: String) async -> Result<Aulas, HTTPRequestError> {
        return await sendRequest(endpoint: SenacEndpoint.horarios(curso: curso), responseModel: Aulas.self)
    }
}
