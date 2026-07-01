//
//  UserViewModel.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation
import SwiftUI
import Observation
import Combine

@MainActor
class UserViewModel: ObservableObject {

    @Published var users: [User] = []

    @Published var isLoading = false

    @Published var error: String?

    private let repository: UserRepository

    init(repository: UserRepository) {
        self.repository = repository
    }

    func loadUsers() {

        Task {

            do {

                isLoading = true

                users = try await repository.getUsers()

                isLoading = false

            } catch {

                isLoading = false

                self.error = error.localizedDescription

            }

        }

    }

}
