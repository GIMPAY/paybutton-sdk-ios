//
//  NetworkLogger.swift
//  PayButton
//
//  Created by Nada Kamel on 04/08/2022.
//

import Foundation

class NetworkLogger {

    static func log(request: URLRequest) {
        #if DEBUG
        print("\n - - - - - - - - - - REQUEST - - - - - - - - - - \n")
        defer { print("\n - - - - - - - - - -  END - - - - - - - - - - \n") }

        var curl = "curl -X \(request.httpMethod ?? "GET")"

        for (key, value) in request.allHTTPHeaderFields ?? [:] {
            curl += " \\\n  -H '\(key): \(value)'"
        }

        if let body = request.httpBody,
           let bodyString = prettyPrinted(body) {
            let escaped = bodyString.replacingOccurrences(of: "'", with: "'\\''")
            curl += " \\\n  -d '\(escaped)'"
        }

        if let url = request.url?.absoluteString {
            curl += " \\\n  '\(url)'"
        }

        print(curl)
        #endif
    }

    static func log(response: URLResponse?, data: Data?, error: Error?) {
        #if DEBUG
        print("\n - - - - - - - - - - RESPONSE - - - - - - - - - - \n")
        defer { print("\n - - - - - - - - - -  END - - - - - - - - - - \n") }

        if let httpResponse = response as? HTTPURLResponse {
            print("Status: \(httpResponse.statusCode)")
        }

        if let error = error {
            print("Error: \(error.localizedDescription)")
        }

        if let data = data, let body = prettyPrinted(data) {
            print("Body:\n\(body)")
        }
        #endif
    }

    private static func prettyPrinted(_ data: Data) -> String? {
        if let json = try? JSONSerialization.jsonObject(with: data),
           let pretty = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted) {
            return String(data: pretty, encoding: .utf8)
        }
        return String(data: data, encoding: .utf8)
    }

}
