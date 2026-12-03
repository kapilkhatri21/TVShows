//
//  APIService.swift
//  TVShows
//
//  Created by Kapil khatri on 03/12/26.
//

import Foundation

// MARK: - HTTP method
enum HTTPMethod: String {
    case get = "GET", post = "POST", put = "PUT", delete = "DELETE"
}

// MARK: - Errors
enum APIError: LocalizedError {
    case invalidURL
    case badStatus(Int)
    case decoding

    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL."
        case .badStatus(let code): return "Server error (\(code))."
        case .decoding: return "Could not read the server response."
        }
    }
}

// MARK: - Endpoint (describes ONE API call)
struct Endpoint {
    let path: String
    var method: HTTPMethod = .get
    var query: [String: String] = [:]
    var headers: [String: String] = [:]
    var body: Data? = nil

    // Convenience for POST/PUT with a JSON body
    static func json<B: Encodable>(_ path: String,
                                   method: HTTPMethod = .post,
                                   body: B) throws -> Endpoint {
        Endpoint(path: path,
                 method: method,
                 headers: ["Content-Type": "application/json"],
                 body: try JSONEncoder().encode(body))
    }
}

// MARK: - Generic API client (reusable for ANY API)
protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
    func send(_ endpoint: Endpoint) async throws          // when response body is not needed
}

struct APIClient: APIClientProtocol {
    private let baseURL: String
    private let session: URLSession

    init(baseURL: String = "https://api.tvmaze.com", session: URLSession = .shared) {
        self.baseURL = baseURL
        self.session = session
    }

    // The ONE generic method: build request -> call -> check status -> decode
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T {
        let data = try await perform(endpoint)
        do { return try JSONDecoder().decode(T.self, from: data) }
        catch { throw APIError.decoding }
    }

    func send(_ endpoint: Endpoint) async throws {
        _ = try await perform(endpoint)
    }

    private func perform(_ endpoint: Endpoint) async throws -> Data {
        guard var components = URLComponents(string: baseURL + endpoint.path) else {
            throw APIError.invalidURL
        }
        if !endpoint.query.isEmpty {
            components.queryItems = endpoint.query.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        guard let url = components.url else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body
        endpoint.headers.forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse else { throw URLError(.badServerResponse) }
        guard (200..<300).contains(http.statusCode) else { throw APIError.badStatus(http.statusCode) }
        return data
    }
}


