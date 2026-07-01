//
//  UserRepositoryImpl.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation


class UserRepositoryImpl: UserRepository {

    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func getUsers() async throws -> [User] {

        try await api.request(endpoint: .users)

    }

}
