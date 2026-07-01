//
//  UserView.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation
import SwiftUI
import Observation
import Combine

struct UserView: View {

    @StateObject
    private var viewModel = UserViewModel(
        repository: UserRepositoryImpl(
            api: URLSessionAPIClient()
        )
    )

    var body: some View {

        NavigationStack {

            List(viewModel.users) { user in

                VStack(alignment: .leading) {

                    Text(user.name)

                    Text(user.email)
                        .font(.caption)
                    
                    Text(String(user.id))
                        .font(.caption2)

                }

            }
            .navigationTitle("Usuarios")
            .task {
                viewModel.loadUsers()
            }

        }

    }

}
