//
//  TVShowsApp.swift
//  TVShows
//
//  Created by Kapil khatri on 03/12/26.
//

import SwiftUI


@main
struct TVShowsApp: App {
    @StateObject private var favorites = FavoritesStore()
    @StateObject private var searchVM = SearchViewModel(service: TVMazeService())
    private let service = TVMazeService()

    var body: some Scene {
        WindowGroup {
            TabView {
                SearchView(vm: searchVM, service: service)
                    .tabItem { Label("Search", systemImage: "magnifyingglass") }
                FavoritesView(service: service)
                    .tabItem { Label("Favorites", systemImage: "heart.fill") }
            }
            .environmentObject(favorites)
        }
    }
}
