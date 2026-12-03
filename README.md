# 📺 TV Show Search & Favorites App

A small iOS application built with **SwiftUI**, **MVVM** and **async/await** that lets users search TV shows, view their details and save favorites, powered by the [TVMaze API](https://www.tvmaze.com/api).

## 📱 Screenshots

| Search Screen | Details Screen |
|:---:|:---:|
| <img src="Screenshots/search.png" width="300"> | <img src="Screenshots/detail.png" width="300"> |

## ✨ Features

### 🔍 Search Screen
- **Live Search**: Search any TV show by name
- **Rich Results**: Poster, show name, rating and genres for every result
- **Debounced Input**: Waits 400 ms after typing to avoid unnecessary API calls
- **Request Cancellation**: Old requests are cancelled when a new query starts

### 📄 Details Screen
- **Hero Poster**: Large poster with gradient, show name and rating badge
- **Genre Chips**: Genres displayed as rounded chips
- **Info Card**: Language, premiere date, end date and status
- **About Section**: Show description with HTML cleaned from the API response
- **Favorite Button**: Heart icon next to the genres to add or remove favorites

### ❤️ Favorites
- Mark or unmark any show as a favorite
- Dedicated **Favorites tab** listing all saved shows
- Favorites are saved on the device and remain after the app restarts

### 🔄 Consistent Favorite State
- One shared `FavoritesStore` is the single source of truth
- Search list, Details screen and Favorites tab always stay in sync

### ⏳ UI States
- **Loading**: Progress indicator while data is fetched
- **Empty**: Message when no results are found
- **Error**: Readable error message with a **Retry** button
- **Idle**: Prompt shown before the user searches

### 🧭 Bottom Navigation
- **Search**: Search and browse shows
- **Favorites**: View saved shows

## 🎨 UI/UX Highlights

- **Clean Design**: Simple and easy to read layout
- **Hero Layout**: Full-width poster on the details screen
- **Card-Based Info**: Details grouped in a rounded card
- **SF Symbols**: Native icons for a familiar iOS look
- **Native Navigation**: `NavigationStack` and `TabView`

## 🛠️ Technical Stack

- **Framework**: SwiftUI
- **Language**: Swift
- **Architecture**: MVVM (Model – View – ViewModel)
- **Concurrency**: async/await with `Task` cancellation
- **Networking**: `URLSession` with a generic, reusable API client
- **State Management**: `ObservableObject`, `@Published`, `@StateObject`, `@EnvironmentObject`
- **Persistence**: `UserDefaults` (JSON encoded favorites)
- **API**: [TVMaze API](https://www.tvmaze.com/api)

## 🏗️ Architecture (MVVM)

```
Models  ->  Services (APIService)  ->  ViewModels  ->  Views
                        FavoritesStore (shared state)
```

| Layer | Responsibility |
|---|---|
| **Model** | Plain `Codable` data (`Show`, `SearchResult`) |
| **Service** | Generic `APIClient` and `TVMazeService`, protocol based and mockable |
| **ViewModel** | Holds presentation state (loading, empty, error), handles user actions. No UIKit/SwiftUI imports |
| **View** | Displays state and forwards user actions |
| **FavoritesStore** | Single source of truth for favorites |

## 🌐 API

| Method | Endpoint | Used for |
|---|---|---|
| GET | `/search/shows?q={query}` | Search shows |
| GET | `/shows/{id}` | Show details |

Base URL: `https://api.tvmaze.com`

## 📦 Installation

### Prerequisites
- macOS with the latest Xcode
- iOS 16.0 or later (simulator or device)

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd TVShows
   ```

2. **Open the project in Xcode**
   ```bash
   open TVShows.xcodeproj
   ```

3. **Run the app**
   Select an iPhone simulator and press `Cmd + R`

## 📂 Project Structure

```
TVShows/
├── App/
│   └── TVShowsApp.swift          # App entry point, tab bar
├── Models/
│   └── Show.swift                # Show, SearchResult
├── Extensions/
│   └── Show+Presentation.swift   # Formatted values (rating, genres, summary)
├── Services/
│   └── APIService.swift          # APIClient, TVMazeServicing, TVMazeService
├── Stores/
│   └── FavoritesStore.swift      # Shared favorites state
├── ViewModels/
│   ├── SearchViewModel.swift
│   └── DetailViewModel.swift
└── Views/
    ├── Search/SearchView.swift
    ├── Detail/DetailView.swift
    ├── Favorites/FavoritesView.swift
    └── Components/
        ├── ShowRow.swift
        ├── PosterView.swift
        └── Message.swift
```

## 🚀 Features Implementation

### Current Features
- ✅ Search TV shows
- ✅ Poster, name, rating and genre in results
- ✅ Details screen with full information
- ✅ Add / remove favorites
- ✅ Favorites tab
- ✅ Favorite status synced across all screens
- ✅ Loading, empty and error states
- ✅ async/await networking
- ✅ MVVM architecture

### Upcoming Features
- 🔄 Unit tests for ViewModels with a mock service
- 🔄 Image caching
- 🔄 Cast and episodes list
- 🔄 Dark mode polish
- 🔄 iPad layout

## 📱 Supported Platforms

- ✅ iPhone (iOS 16+)
- 🔄 iPad

## 👨‍💻 Developer

Built as a practical coding task to demonstrate MVVM, async/await and clean, testable architecture in SwiftUI.

## 🙏 Acknowledgments

- [TVMaze](https://www.tvmaze.com/api) for the free TV show API
- Apple for SwiftUI and SF Symbols

---

**Note**: This is a demo project created for a coding task.

