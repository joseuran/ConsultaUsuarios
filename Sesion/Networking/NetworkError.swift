//
//  NetworkError.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation


enum NetworkError: LocalizedError {

    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingError
    case encodingError
    case noInternet
    case timeout
    case unauthorized
    case forbidden
    case serverError
    case unknown(Error)

    var errorDescription: String? {

        switch self {

        case .invalidURL:
            return "La URL no es válida."

        case .invalidResponse:
            return "La respuesta del servidor no es válida."

        case .invalidStatusCode(let code):
            return "Error HTTP: \(code)."

        case .decodingError:
            return "No se pudo interpretar la respuesta."

        case .encodingError:
            return "No se pudo enviar la información."

        case .noInternet:
            return "No hay conexión a Internet."

        case .timeout:
            return "La solicitud tardó demasiado."

        case .unauthorized:
            return "Sesión expirada."

        case .forbidden:
            return "No tienes permisos."

        case .serverError:
            return "Error interno del servidor."

        case .unknown(let error):
            return error.localizedDescription
        }

    }

}
