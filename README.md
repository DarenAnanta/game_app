# Game Catalog

A Flutter app that lists free-to-play games from the [FreeToGame API](https://www.freetogame.com/api-doc), organised with an MVVM-style structure and typed JSON models.

Built during a Mobile Programming practicum on GUI design, navigation, and API integration with JSON serialization.

---

## Features

- Fetches the game list from the FreeToGame API and shows cover, title and genre
- Loading and error states with `FutureBuilder`
- Named-route navigation to a detail screen, passing the selected game ID
- Typed models generated with `json_serializable`, including nested objects (system requirements, screenshots)

## Status

The detail screen is a placeholder that shows the selected game ID. The data model and API call for game details (`fetchGameDetail`) are already in place.

## Project structure

```text
lib/
├── main.dart                  # app entry and routes
├── model/
│   ├── game.dart              # list item model
│   ├── detailgame.dart        # detail model (json_serializable)
│   └── detailgame.g.dart      # generated code
├── viewmodel/
│   └── fetchgame.dart         # API calls
└── view/
    ├── home.dart              # game list
    └── detail.dart            # detail screen
```

## Getting started

```bash
flutter pub get
flutter run
```

After changing a model annotated with `@JsonSerializable`, regenerate code:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Tech stack

Flutter · `http` · `json_annotation` / `json_serializable` · `build_runner`
