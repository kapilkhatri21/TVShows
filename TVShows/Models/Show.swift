import Foundation

// MARK: - Model (plain data)
struct Show: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let language: String?
    let genres: [String]
    let status: String?
    let premiered: String?
    let ended: String?
    let summary: String?
    let rating: Rating?
    let image: Poster?

    struct Rating: Codable, Hashable { let average: Double? }
    struct Poster: Codable, Hashable { let medium: String?; let original: String? }
}

struct SearchResult: Decodable {
    let score: Double
    let show: Show
}
