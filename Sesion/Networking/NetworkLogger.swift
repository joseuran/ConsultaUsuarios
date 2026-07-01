import Foundation

struct NetworkLogger {

    // MARK: - Request

    static func logRequest(_ request: URLRequest) {

        print("")
        print("════════════════════════════════════════════")
        print("🚀 REQUEST")
        print("════════════════════════════════════════════")

        print("URL:")
        print(request.url?.absoluteString ?? "-")

        print("\nMethod:")
        print(request.httpMethod ?? "-")

        if let headers = request.allHTTPHeaderFields,
           !headers.isEmpty {

            print("\nHeaders:")

            headers.forEach {
                print("\($0.key): \($0.value)")
            }

        }

        if let body = request.httpBody,
           let json = prettyJSON(from: body) {

            print("\nBody:")
            print(json)

        }

        print("════════════════════════════════════════════")
        print("")
    }

    // MARK: - Response

    static func logResponse(
        data: Data,
        response: URLResponse,
        duration: TimeInterval
    ) {

        guard let http = response as? HTTPURLResponse else {
            return
        }

        print("")
        print("════════════════════════════════════════════")
        print("✅ RESPONSE")
        print("════════════════════════════════════════════")

        print("Status:")
        print(http.statusCode)

        print("\nURL:")
        print(http.url?.absoluteString ?? "-")

        print("\nTime:")
        print(String(format: "%.3f segundos", duration))

        if !http.allHeaderFields.isEmpty {

            print("\nHeaders:")

            http.allHeaderFields.forEach {
                print("\($0.key): \($0.value)")
            }

        }

        if let json = prettyJSON(from: data) {

            print("\nBody:")
            print(json)

        } else if let text = String(data: data, encoding: .utf8) {

            print("\nBody:")
            print(text)

        }

        print("════════════════════════════════════════════")
        print("")
    }

    // MARK: - Error

    static func logError(_ error: Error) {

        print("")
        print("════════════════════════════════════════════")
        print("❌ NETWORK ERROR")
        print("════════════════════════════════════════════")

        print(error.localizedDescription)

        print("════════════════════════════════════════════")
        print("")
    }

    // MARK: - Pretty JSON

    private static func prettyJSON(from data: Data) -> String? {

        guard
            let object = try? JSONSerialization.jsonObject(with: data),
            let prettyData = try? JSONSerialization.data(
                withJSONObject: object,
                options: [.prettyPrinted]
            )
        else {
            return nil
        }

        return String(data: prettyData, encoding: .utf8)
    }

}
