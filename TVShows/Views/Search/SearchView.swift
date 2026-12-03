import SwiftUI

struct SearchView: View {
    @ObservedObject var vm: SearchViewModel
    let service: TVMazeServicing
    @EnvironmentObject var favorites: FavoritesStore

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Search")
                .searchable(text: $vm.query, prompt: "Search TV shows")
                .navigationDestination(for: Show.self) { show in
                    DetailView(vm: DetailViewModel(show: show, service: service, favorites: favorites))
                }
        }
    }

    @ViewBuilder private var content: some View {
        switch vm.state {
        case .idle: Message(icon: "magnifyingglass", text: "Search for a TV show")
        case .loading: ProgressView().frame(maxWidth: .infinity, maxHeight: .infinity)
        case .empty: Message(icon: "questionmark.circle", text: "No results found")
        case .failed(let msg):
            Message(icon: "exclamationmark.triangle", text: msg, action: ("Retry", vm.retry))
        case .loaded(let shows):
            List(shows) { show in NavigationLink(value: show) { ShowRow(show: show) } }
        }
    }
}
