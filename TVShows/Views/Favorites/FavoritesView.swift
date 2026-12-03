import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favorites: FavoritesStore
    let service: TVMazeServicing
    var body: some View {
        NavigationStack {
            Group {
                if favorites.favorites.isEmpty {
                    Message(icon: "heart", text: "No favorites yet")
                } else {
                    List(favorites.favorites) { show in NavigationLink(value: show) { ShowRow(show: show) } }
                }
            }
            .navigationTitle("Favorites")
            .navigationDestination(for: Show.self) { show in
                DetailView(vm: DetailViewModel(show: show, service: service, favorites: favorites))
            }
        }
    }
}
