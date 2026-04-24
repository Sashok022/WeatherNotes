# WeatherNotes 🌤️

A SwiftUI iOS app that lets you create notes with automatic weather data capture.

## Features

- **Add notes** with automatic weather snapshot at time of creation
- **List view** showing all notes with temperature and weather icon
- **Detail view** with full weather breakdown (temp, feels like, humidity, wind)
- **Dark mode** support via system adaptive colors
- **Offline resilience** — notes save successfully even without network
- **Error handling** with user-friendly banners

---

## Architecture

```
MVVM + Service Layer
```

```
WeatherNotes/
├── Models/
│   ├── Note.swift              — Core data model (Codable, Identifiable)
│   ├── WeatherData.swift       — Weather + OpenWeather API response models
│   └── AppError.swift          — Typed error enum with recovery suggestions
│
├── ViewModels/
│   ├── NoteListViewModel.swift — Drives list screen, handles deletion
│   ├── AddNoteViewModel.swift  — Manages save flow + async weather fetch
│   └── NoteDetailViewModel.swift — Detail display + weather refresh
│
├── Views/
│   ├── NoteList/NoteListView.swift
│   ├── AddNote/AddNoteView.swift
│   ├── NoteDetail/NoteDetailView.swift
│   └── Components/
│       ├── WeatherIconView.swift    — AsyncImage with SF Symbol fallback
│       ├── WeatherViews.swift       — WeatherBadgeView + WeatherDetailCard
│       ├── NoteRowView.swift        — List row with weather badge
│       └── ErrorBannerView.swift    — Contextual error display
│
├── Services/
│   ├── WeatherService.swift    — URLSession networking, protocol-based
│   └── NoteStore.swift         — UserDefaults persistence, ObservableObject
│
└── Utilities/
    ├── Config.swift            — API key, constants
    └── DateFormatting.swift    — Date extension helpers
```

---

## Getting Started

### 1. Get an API Key

1. Register at [openweathermap.org](https://openweathermap.org/api)
2. Copy your free API key

### 2. Add the API Key

Open `Utilities/Config.swift` and replace:

```swift
static let weatherAPIKey = "YOUR_API_KEY_HERE"
```

with your actual key.

### 3. Run

Build and run on Simulator or device (iOS 17.0+).

---

## Technical Details

| Aspect | Implementation |
|---|---|
| UI Framework | SwiftUI |
| Architecture | MVVM |
| Networking | `URLSession` + `async/await` |
| Persistence | `UserDefaults` (JSON-encoded) |
| Concurrency | Swift Concurrency (`async/await`, `@MainActor`) |
| Reactive | Combine (`@Published`, `ObservableObject`) |
| Min iOS | 17.0 |

### Error Handling

- `AppError` enum covers: no network, invalid response, decoding failure, missing API key
- Notes always save — weather failure is non-blocking (banner shown, nil weather stored)
- Detail screen allows manual weather re-fetch if initial fetch failed

### Dark Mode

All colors use adaptive system color semantics (`Color(.systemGroupedBackground)`, `Color(.secondarySystemGroupedBackground)`, etc.) — dark mode works automatically.

---

## GitFlow Branch Structure

```
main
├── feature/weather-service      — WeatherService + models
├── feature/add-note             — AddNoteView + AddNoteViewModel
└── feature/list-screen          — NoteListView + NoteDetailView
```

### Suggested Commit Sequence

```bash
# feature/weather-service
git commit -m "feat: add WeatherData and AppError models"
git commit -m "feat: implement WeatherService with URLSession"
git commit -m "test: add WeatherService error handling"

# feature/add-note
git commit -m "feat: add Note model with Codable conformance"
git commit -m "feat: implement NoteStore with UserDefaults persistence"
git commit -m "feat: add AddNoteViewModel with async weather fetch"
git commit -m "feat: build AddNoteView with loading state"

# feature/list-screen
git commit -m "feat: implement NoteListView with swipe-to-delete"
git commit -m "feat: add NoteDetailView with full weather card"
git commit -m "feat: add WeatherIconView with SF Symbol fallback"
git commit -m "feat: add dark mode support via adaptive colors"
```

---

## Bonus

- ✅ Dark mode (adaptive system colors throughout)
- ✅ Protocol-based `WeatherServiceProtocol` for easy unit testing
- ✅ `@MainActor` annotation for thread-safe UI updates
- ✅ Graceful degradation — app fully functional without weather data
