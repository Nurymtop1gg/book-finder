# BookFinder

BookFinder is a Flutter application that helps users discover books and manage their personal reading library.

## Features

- Demo authentication with secure token storage.
- Book search using Open Library API.
- Personal library with local CRUD operations.
- Reading status and personal notes.
- Offline demonstration mode.
- Dark and light themes.
- Adaptive layouts.

## Screens

1. Login
2. Book Catalog
3. Book Details
4. My Library
5. Edit Book
6. Settings
7. About

## Architecture

The application uses a feature-based architecture.

- Models represent application data.
- Repositories manage data sources.
- Providers manage application state using ChangeNotifier.
- Screens display data and handle user interaction.
- Core contains shared application components.

## Demo Account

Email: student@kbtu.kz

Password: 123456

## Run

`flutter pub get`

`flutter run --dart-define=USE_FAKES=true`

## Build

`flutter build apk --release --target-platform android-arm64 --dart-define=USE_FAKES=true --obfuscate --split-debug-info=build/symbols/1.1.0`

## Testing

`flutter test`

20 tests passed in 9 seconds in the local development environment.

## Screenshots

![Login](docs/login.png)

![Catalog](docs/catalog.png)

![Details](docs/details.png)

![Library](docs/library.png)

## Current Limitations

- Library CRUD uses local storage rather than a remote backend.
- Catalog file caching is not implemented.
- Authentication uses demo credentials.
- Production release signing is not configured.

## Developer

Nurym

Development assisted by ChatGPT.