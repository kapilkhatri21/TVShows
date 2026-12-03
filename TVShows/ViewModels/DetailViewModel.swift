import Foundation
import Combine

@MainActor
final class DetailViewModel: ObservableObject {
    enum State { case loaded, loading, failed(String) }

    @Published private(set) var show: Show        // starts with list data, refreshed from /shows/{id}
    @Published private(set) var state: State = .loading
    var isFavorite: Bool { favorites.isFavorite(show.id) }

    private let service: TVMazeServicing
    private let favorites: FavoritesStore
    private var bag = Set<AnyCancellable>()

    init(show: Show, service: TVMazeServicing, favorites: FavoritesStore) {
        self.show = show; self.service = service; self.favorites = favorites
        // Re-render when favorites change anywhere in the app.
        favorites.objectWillChange.sink { [weak self] _ in self?.objectWillChange.send() }.store(in: &bag)
    }

    func load() async {
        state = .loading
        do {
            show = try await service.show(id: show.id)
            state = .loaded
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func toggleFavorite() { favorites.toggle(show) }
}
