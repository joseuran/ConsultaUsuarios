//
//  APIClient.swift
//  Sesion
//
//  Created by Jose Duran on 01/07/26.
//

import Foundation

protocol APIClient {

    func request<T: Decodable>(
        endpoint: Endpoint
    ) async throws -> T

}

class URLSessionAPIClient: APIClient {

    func request<T: Decodable>(
        endpoint: Endpoint
    ) async throws -> T {
        var request = URLRequest(url: endpoint.url)

        request.httpMethod = endpoint.method.rawValue
        
        // Si tienes headers
               // endpoint.headers.forEach {
               //     request.setValue($0.value, forHTTPHeaderField: $0.key)
               // }

               // Si tienes body
               // request.httpBody = endpoint.body

               #if DEBUG
               NetworkLogger.logRequest(request)
               let startTime = Date()
               #endif

        do {

            let (data, response) = try await URLSession.shared.data(for: request)

            #if DEBUG
            NetworkLogger.logResponse(
                data: data,
                response: response,
                duration: Date().timeIntervalSince(startTime)
            )
            #endif
            
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw NetworkError.invalidResponse
            }

            switch httpResponse.statusCode {

            case 200...299:
                break

            case 401:
                throw NetworkError.unauthorized

            case 403:
                throw NetworkError.forbidden

            case 500...599:
                throw NetworkError.serverError

            default:
                throw NetworkError.invalidStatusCode(httpResponse.statusCode)
            }

            do {

                return try JSONDecoder().decode(T.self, from: data)

            } catch {

                throw NetworkError.decodingError

            }

        } catch let error as URLError {

            switch error.code {

            case .notConnectedToInternet:
                throw NetworkError.noInternet

            case .timedOut:
                throw NetworkError.timeout

            default:
                throw NetworkError.unknown(error)

            }

        } catch {

            throw NetworkError.unknown(error)

        }

    }

}

