# Book Store

A Flutter book-store app for browsing a curated library, exploring genres, and
saving books to a personal liked list.

## Features

- Browse featured and recommended books by genre.
- View book details and listing information.
- Sign in with the demo account or create an account.
- Manage a profile and keep liked books separate between accounts.
- Visit account, privacy policy, and contact screens.

## Demo account

- **Email:** `demo@bookstore.test`
- **Password:** `demo1234`

This is a local demo: books and accounts use sample data, and new accounts,
profile changes, and likes are stored in memory only. They reset when the app
restarts; no backend or persistent storage is configured.

## Run the app

From this project folder, run:

```bash
flutter pub get
flutter run
```

Run the tests and static analysis with:

```bash
flutter test
flutter analyze
```

## Project layout

- `lib/screens/` - app screens and navigation destinations
- `lib/state/` - account and liked-book state
- `lib/data/` - sample books, genres, and demo account
- `lib/models/` - book, genre, and user models
- `lib/widgets/` - shared UI components
- `assets/images/` - app imagery
