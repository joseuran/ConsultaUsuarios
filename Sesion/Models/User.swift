//
//  User.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
}
