import SwiftUI

struct ShowRow: View {
    let show: Show
    @EnvironmentObject var favorites: FavoritesStore
    var body: some View {
        HStack(spacing: 12) {
            PosterView(url: show.posterURL).frame(width: 60, height: 85).clipShape(RoundedRectangle(cornerRadius: 6))
            VStack(alignment: .leading, spacing: 4) {
                Text(show.name).font(.headline)
                Text(show.ratingText).font(.subheadline)
                Text(show.genresText).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Button { favorites.toggle(show) } label: {
                Image(systemName: favorites.isFavorite(show.id) ? "heart.fill" : "heart").foregroundColor(.red)
            }.buttonStyle(.borderless)
        }
    }
}
