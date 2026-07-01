//
//  Endpoint.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation
enum Endpoint {

    case users

    var url: URL {

        switch self {

        case .users:
            return URL(string: "https://jsonplaceholder.typicode.com/users")!

        }

    }
    
    var method: HTTPMethod {

            switch self {

            case .users:
                return .GET


            }

        }

}

enum HTTPMethod: String {
    case GET
    case POST
    case PUT
    case DELETE
    case PATCH
}
