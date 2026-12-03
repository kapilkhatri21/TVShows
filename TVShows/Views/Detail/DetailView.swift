import SwiftUI

struct DetailView: View {
    @StateObject var vm: DetailViewModel
    init(vm: DetailViewModel) { _vm = StateObject(wrappedValue: vm) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                hero
                VStack(alignment: .leading, spacing: 20) {
                    genreChips
                    infoCard
                    about
                    statusView
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
        .task { await vm.load() }
    }

    // MARK: - Hero (poster + gradient + title + rating)
    private var hero: some View {
        ZStack(alignment: .bottomLeading) {
            AsyncImage(url: vm.show.posterURL) { phase in
                switch phase {
                case .success(let image):
                    image.resizable().scaledToFill()
                default:
                    Color.gray.opacity(0.2)
                        .overlay(Image(systemName: "tv").font(.largeTitle).foregroundColor(.secondary))
                }
            }
            .frame(height: 420)
            .frame(maxWidth: .infinity)
            .clipped()

            LinearGradient(colors: [.clear, .black.opacity(0.85)],
                           startPoint: .center, endPoint: .bottom)

            VStack(alignment: .leading, spacing: 8) {
                Text(vm.show.name)
                    .font(.largeTitle.bold())
                    .foregroundColor(.white)
                Text(vm.show.ratingText)
                    .font(.subheadline.bold())
                    .padding(.horizontal, 10).padding(.vertical, 5)
                    .background(Color.yellow)
                    .foregroundColor(.black)
                    .clipShape(Capsule())
            }
            .padding()
        }
        .frame(height: 420)
    }

    // MARK: - Genre chips + favorite heart
    private var genreChips: some View {
        HStack(spacing: 12) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(vm.show.genres.isEmpty ? ["No genre"] : vm.show.genres, id: \.self) { genre in
                        Text(genre)
                            .font(.footnote.weight(.medium))
                            .padding(.horizontal, 12).padding(.vertical, 6)
                            .background(Color.accentColor.opacity(0.15))
                            .foregroundColor(.accentColor)
                            .clipShape(Capsule())
                    }
                }
            }

            Button { vm.toggleFavorite() } label: {
                Image(systemName: vm.isFavorite ? "heart.fill" : "heart")
                    .font(.title3)
                    .foregroundColor(.red)
                    .frame(width: 44, height: 44)
                    .background(Color.red.opacity(0.12))
                    .clipShape(Circle())
            }
        }
    }

    // MARK: - Info card
    private var infoCard: some View {
        VStack(spacing: 0) {
            infoRow("globe", "Language", vm.show.languageText)
            Divider()
            infoRow("calendar", "Premiered", vm.show.premiered ?? "N/A")
            if let ended = vm.show.ended {
                Divider()
                infoRow("calendar.badge.checkmark", "Ended", ended)
            }
            Divider()
            infoRow("antenna.radiowaves.left.and.right", "Status", vm.show.status ?? "N/A")
        }
        .padding(.horizontal)
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private func infoRow(_ icon: String, _ title: String, _ value: String) -> some View {
        HStack {
            Image(systemName: icon).foregroundColor(.accentColor).frame(width: 24)
            Text(title).foregroundColor(.secondary)
            Spacer()
            Text(value).fontWeight(.medium)
        }
        .padding(.vertical, 12)
    }

    // MARK: - About
    private var about: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("About").font(.title3.bold())
            Text(vm.show.plainSummary)
                .font(.body)
                .foregroundColor(.secondary)
                .lineSpacing(4)
        }
    }

    // MARK: - Loading / error
    @ViewBuilder private var statusView: some View {
        switch vm.state {
        case .loading:
            ProgressView().frame(maxWidth: .infinity)
        case .failed(let message):
            VStack(spacing: 8) {
                Text(message).foregroundColor(.red).multilineTextAlignment(.center)
                Button("Retry") { Task { await vm.load() } }.buttonStyle(.bordered)
            }
            .frame(maxWidth: .infinity)
        case .loaded:
            EmptyView()
        }
    }
}
