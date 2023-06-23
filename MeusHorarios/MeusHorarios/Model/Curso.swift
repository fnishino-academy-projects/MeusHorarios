//
//  Model.swift
//  MeuHorario
//
//  Created by Beatriz Gomes on 25/02/21.
//

import Foundation

// MARK: - Response Cursos
struct Response: Codable {
    let response: String
    let cursos: [Curso]
}

// MARK: - Curso
struct Curso: Codable {
    let id, nome: String
}
