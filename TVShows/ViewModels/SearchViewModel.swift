import Foundation
import Combine

@MainActor
final class SearchViewModel: ObservableObject {
    enum State { case idle, loading, empty, loaded([Show]), failed(String) }

    @Published private(set) var state: State = .idle
    @Published var query = "" { didSet { queryChanged() } }

    private let service: TVMazeServicing
    private var task: Task<Void, Never>?

    init(service: TVMazeServicing) { self.service = service }

    func retry() { queryChanged(debounce: false) }

    private func queryChanged(debounce: Bool = true) {
        task?.cancel()
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { state = .idle; return }
        state = .loading
        task = Task { [weak self] in
            if debounce { try? await Task.sleep(nanoseconds: 400_000_000) }
            guard !Task.isCancelled, let self else { return }
            do {
                let shows = try await self.service.search(query: q)
                guard !Task.isCancelled else { return }
                self.state = shows.isEmpty ? .empty : .loaded(shows)
            } catch {
                if Task.isCancelled || (error as? URLError)?.code == .cancelled { return }
                self.state = .failed(error.localizedDescription)
            }
        }
    }
}
