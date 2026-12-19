# 🎬 Plot Twist

**Discover movies. Build your collection. Track what you watch.**

Plot Twist is a Flutter-based movie discovery and tracking application inspired by platforms such as Letterboxd. It allows users to explore popular and trending movies, search for movies, view detailed information, discover cast members and trailers, and organize their personal movie collections.

The application uses **The Movie Database (TMDB) API** to retrieve movie information, **Provider** for state management, **Firebase Authentication** for user authentication, and **SharedPreferences** for local data persistence.

---

## ✨ Features

### 🎥 Movie Discovery
- Browse popular movies.
- Explore trending movies.
- View movie posters and backdrops.
- Display movie ratings and release dates.
- Read movie descriptions and overviews.

### 🔎 Movie Search
- Search for movies by title.
- Display matching search results.
- Open movie details directly from search results.

### 📖 Movie Details
- View detailed movie information.
- Display movie posters and backdrops.
- Explore cast members.
- View available movie trailers.
- Open trailers using an external video application.
- Add or remove movies from the watchlist.
- Mark movies as watched.
- Like or unlike movies.
- Rate movies.

### 📚 Personal Movie Collections
- **Watchlist:** Save movies you plan to watch.
- **Watched:** Track movies you have watched.
- **Liked:** Keep your favorite movies in one place.
- View and manage personal collections.
- Save collection data locally using SharedPreferences.

### 👤 User Profile
- Access the profile screen.
- View personal movie collection statistics.
- Navigate to watchlist, watched, and liked collections.
- View account information.

### 🔐 Authentication
- User registration.
- User login.
- Firebase Authentication integration.
- Logout functionality.
- Authentication-aware application navigation.

### 🌍 Localization
- English and Arabic localization.
- Separate translation resources using ARB files.
- Generated Flutter localization classes.

### ⭐ Personal Ratings
- Rate movies from the movie details screen.
- Manage personal movie ratings.
- Store rating information locally.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| Provider | State management |
| ChangeNotifier | Notifying UI about state changes |
| Dio | HTTP requests and API communication |
| TMDB API | Movie information and media data |
| Firebase Authentication | User authentication |
| SharedPreferences | Local data persistence |
| GoRouter | Application navigation and routing |
| Flutter Localization | Arabic and English translations |
| Material Design | User interface components |
| Android Studio | Development environment |

---

## 🏗️ Project Architecture

Plot Twist follows an organized architecture that separates data models, application state, external services, navigation, screens, and reusable UI components.

### Project Structure

```text
lib/
│
├── l10n/
│   ├── app_ar.arb
│   ├── app_en.arb
│   └── generated/
│       ├── app_localizations.dart
│       ├── app_localizations_ar.dart
│       └── app_localizations_en.dart
│
├── models/
│   ├── cast_member.dart
│   ├── movie.dart
│   └── movie_video.dart
│
├── providers/
│   ├── auth_provider.dart
│   ├── locale_provider.dart
│   ├── movie_activity_provider.dart
│   ├── movie_details_provider.dart
│   ├── movie_provider.dart
│   ├── rating_provider.dart
│   └── watchlist_provider.dart
│
├── routing/
│   └── router.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── liked_screen.dart
│   ├── login_screen.dart
│   ├── movie_details_screen.dart
│   ├── profile_screen.dart
│   ├── registration_screen.dart
│   ├── search_screen.dart
│   ├── watched_screen.dart
│   └── watchlist_screen.dart
│
├── services/
│   ├── auth_service.dart
│   ├── movie_service.dart
│   └── storage_service.dart
│
├── widgets/
│   ├── movie_details_widgets/
│   │   ├── movie_activity_buttons.dart
│   │   ├── movie_cast_section.dart
│   │   ├── movie_detail_header.dart
│   │   ├── movie_info_section.dart
│   │   ├── movie_rating.dart
│   │   └── movie_trailer_section.dart
│   │
│   ├── main_navigation_shell.dart
│   ├── movie_collection.dart
│   ├── movie_horizontal_list.dart
│   ├── search_field.dart
│   └── watchlist_movie_card.dart
│
├── main.dart
└── theme.dart
```

### Architecture Responsibilities

#### 1. Models

The `models` directory defines the application's data structures.

- `movie.dart`: Represents a movie and its information.
- `cast_member.dart`: Represents cast members associated with a movie.
- `movie_video.dart`: Represents movie videos and trailers.

Models provide JSON conversion methods such as `fromJson()` to transform API responses into Dart objects.

#### 2. Services

The `services` directory handles communication with external services and local storage.

- `movie_service.dart`: Communicates with the TMDB API using Dio.
- `auth_service.dart`: Handles authentication operations using Firebase Authentication.
- `storage_service.dart`: Saves and retrieves locally stored application data using SharedPreferences.

#### 3. Providers

The `providers` directory manages application state using Provider and ChangeNotifier.

| Provider | Responsibility |
|---|---|
| `auth_provider.dart` | Manages authentication state and authentication operations. |
| `locale_provider.dart` | Manages the application's selected language. |
| `movie_provider.dart` | Manages popular, trending, and searched movies. |
| `movie_details_provider.dart` | Manages detailed movie information. |
| `movie_activity_provider.dart` | Manages watched and liked movies. |
| `watchlist_provider.dart` | Manages the user's watchlist. |
| `rating_provider.dart` | Manages personal movie ratings. |

Providers separate application logic and state from the user interface.

#### 4. Screens

The `screens` directory contains the main application pages.

- Home Screen
- Search Screen
- Movie Details Screen
- Watchlist Screen
- Watched Movies Screen
- Liked Movies Screen
- Profile Screen
- Login Screen
- Registration Screen

Each screen is responsible for presenting information and handling user interactions.

#### 5. Widgets

The `widgets` directory contains reusable UI components.

The `movie_details_widgets` subdirectory organizes the movie details interface into smaller components:

- Movie detail header.
- Movie information section.
- Cast section.
- Trailer section.
- Movie activity buttons.
- Movie rating section.

Other reusable widgets include movie collections, horizontal movie lists, search fields, watchlist movie cards, and the main navigation shell.

#### 6. Routing

The `routing` directory contains `router.dart`, which configures application navigation using GoRouter.

It centralizes route definitions and supports navigation between screens, including authentication-aware navigation.

#### 7. Localization

The `l10n` directory contains the application's translation resources.

- `app_en.arb`: English translations.
- `app_ar.arb`: Arabic translations.
- `generated/`: Generated localization classes used by Flutter.

This structure makes it easier to maintain and extend language support.

#### 8. Main Application Files

- `main.dart`: Initializes the application and registers providers.
- `theme.dart`: Defines the application's theme and visual styling.

---

## 🧠 State Management: Provider

Plot Twist uses the Provider package with ChangeNotifier to manage application state.

Instead of placing all application logic inside widgets, the project separates state management into dedicated providers.

### How State Management Works

For example, when a user adds a movie to their watchlist:

1. The movie details screen receives the user's interaction.
2. The screen calls `toggleMovie()` inside `WatchlistProvider`.
3. The provider updates the watchlist.
4. The provider saves the updated collection through `StorageService`.
5. `notifyListeners()` notifies listening widgets.
6. The relevant UI components rebuild with the updated information.

### Why Provider?

Provider was selected because:

- It integrates naturally with Flutter.
- It is relatively easy to understand and maintain.
- It works well with ChangeNotifier.
- It separates UI components from business logic.
- It is suitable for the current complexity of the application.

---

## 🌐 TMDB API Integration

Plot Twist uses **The Movie Database (TMDB)** API to retrieve movie information.

API documentation:

[TMDB Developer Documentation](https://developer.themoviedb.org/docs)

The application retrieves:

- Popular movies.
- Trending movies.
- Movie search results.
- Movie details.
- Movie credits.
- Movie videos and trailers.

### API Configuration

A TMDB API Read Access Token is required to access the API.

1. Create an account at [TMDB](https://www.themoviedb.org/).
2. Open your account settings.
3. Navigate to the API section.
4. Generate an API Read Access Token.

The application reads the token using Dart's compile-time environment configuration:

```dart
const accessToken = String.fromEnvironment(
  'TMDB_ACCESS_TOKEN',
);
```

**Security note:** Never commit API tokens or other secrets to a public GitHub repository. A token passed through `--dart-define` is still embedded in the compiled application and can potentially be extracted. A backend proxy is recommended for production applications.

---

## 🔐 Firebase Authentication

Firebase Authentication is used to manage user authentication.

The authentication implementation is organized into two main parts:

- `AuthService`: Handles communication with Firebase Authentication.
- `AuthProvider`: Exposes authentication state and operations to the application's UI.

This separation keeps authentication logic outside the screens and makes the application easier to maintain.

Firebase configuration is required before using authentication functionality.

---

## 💾 Local Data Persistence

Plot Twist uses SharedPreferences to store selected application data locally.

The stored information includes:

- Watchlist movies.
- Watched movies.
- Liked movies.
- Personal movie ratings.

The `StorageService` is responsible for saving and retrieving this information.

This allows saved collections and ratings to remain available after restarting the application.

**Note:** SharedPreferences is intended for simple local persistence, not secure storage of sensitive information.

---

## 🌍 Localization Setup

The application includes English and Arabic translation resources.

Translation files are located in:

```text
lib/l10n/
├── app_ar.arb
├── app_en.arb
└── generated/
```

To regenerate localization files after modifying translation resources, run:

```bash
flutter gen-l10n
```

---

## 🔮 Future Improvements

Possible improvements for future versions include:

- Add written movie reviews.
- Add cloud synchronization for personal movie collections.
- Introduce personalized movie recommendations.
- Expand movie discovery and filtering options.
- Add more UI animations and transitions.
- Expand automated testing.

---
## 📦 Download APK

Download the latest Release APK from [GitHub Releases](https://github.com/AhmedRamzy10/PlotTwist/releases/latest).

## 📄 Credits

- Movie information and images provided by [The Movie Database (TMDB)](https://www.themoviedb.org/).
- Built with [Flutter](https://flutter.dev/).
- State management powered by [Provider](https://pub.dev/packages/provider).
- Navigation powered by [GoRouter](https://pub.dev/packages/go_router).
- Authentication powered by [Firebase Authentication](https://firebase.google.com/docs/auth).

This product uses the TMDB API but is not endorsed or certified by TMDB.
