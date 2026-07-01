//
//  UserRepository.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation

protocol UserRepository {

    func getUsers() async throws -> [User]

}
