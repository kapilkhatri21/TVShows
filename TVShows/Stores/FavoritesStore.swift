import Foundation
import Combine
/// Single source of truth for favorites. Search, Detail and Favorites all observe this one instance,
/// so status can never drift between screens.
@MainActor
final class FavoritesStore: ObservableObject {
    @Published private(set) var favorites: [Show] = []
    private let key = "favorite_shows"
    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: key),
           let saved = try? JSONDecoder().decode([Show].self, from: data) {
            favorites = saved
        }
    }

    func isFavorite(_ id: Int) -> Bool { favorites.contains { $0.id == id } }

    func toggle(_ show: Show) {
        if let i = favorites.firstIndex(where: { $0.id == show.id }) {
            favorites.remove(at: i)
        } else {
            favorites.append(show)
        }
        if let data = try? JSONEncoder().encode(favorites) { defaults.set(data, forKey: key) }
    }
}
