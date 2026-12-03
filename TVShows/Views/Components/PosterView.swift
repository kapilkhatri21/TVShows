import SwiftUI

struct PosterView: View {
    let url: URL?
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let img): img.resizable().scaledToFill()
            default: Color.gray.opacity(0.2).overlay(Image(systemName: "tv").foregroundColor(.secondary))
            }
        }
    }
}
