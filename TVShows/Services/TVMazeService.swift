import Foundation

// MARK: - TVMaze service (only lists the endpoints)
protocol TVMazeServicing {
    func search(query: String) async throws -> [Show]
    func show(id: Int) async throws -> Show
}

struct TVMazeService: TVMazeServicing {
    private let client: APIClientProtocol
    init(client: APIClientProtocol = APIClient()) { self.client = client }

    // GET /search/shows?q={query}
    func search(query: String) async throws -> [Show] {
        let results: [SearchResult] = try await client.request(
            Endpoint(path: "/search/shows", query: ["q": query])
        )
        return results.map(\.show)
    }

    // GET /shows/{id}
    func show(id: Int) async throws -> Show {
        try await client.request(Endpoint(path: "/shows/\(id)"))
    }


}
