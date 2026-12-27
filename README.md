<div align="center">
  <img src="./assets/repo-banner.svg" alt="Movify — Movies App Banner" width="100%" />
  <br /><br />
  <img src="assets/logo/Grey%20Orange%20Minimalist%20Film%20Production%20Logo_3.png" width="160" alt="Movify Official Logo" />
  <br /><br />
  <a href="https://github.com/Moatasem-Official/movies_app/actions/workflows/flutter-ci.yml">
    <img src="https://github.com/Moatasem-Official/movies_app/actions/workflows/flutter-ci.yml/badge.svg" alt="Flutter CI" />
  </a>
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-%3E%3D3.4.0%20%3C4.0.0-0175C2?logo=dart&logoColor=white" alt="Dart SDK" />
  <img src="https://img.shields.io/badge/Architecture-Feature--First%20Clean-F97316" alt="Clean Architecture" />
  <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-38BDF8" alt="BLoC / Cubit" />
</div>

# Movify — Movies Discovery App

**Movify** is a Flutter movie discovery application powered by the **TMDB v3 API**, engineered with **Feature-First Clean Architecture**, **BLoC / Cubit**, **Dio + Retrofit**, **GetIt** dependency injection, **Hive** offline caching, and **English / Arabic (LTR & RTL)** localization.

> **TMDB Attribution Notice:** *This product uses the TMDB API but is not endorsed or certified by TMDB.*

---

## Architecture Overview

```mermaid
flowchart TB
    Entry["lib/main.dart<br/>Hive Init · GetIt DI · LocaleCubit · ThemeCubit · NetworkCubit"] --> Router["AppRouter<br/>Named Route Injection"]
    Router --> Features["9 Feature Modules (lib/features/)"]

    subgraph FeatureLayer["Feature-First Clean Architecture"]
        direction LR
        Presentation["Presentation<br/>Screens · Widgets · Cubits"] --> Domain["Domain<br/>Entities · Use Cases · Repo Contracts"]
        Domain --> Data["Data<br/>Models · Repo Impl · Data Sources"]
    end

    Features --> FeatureLayer
    Data --> Remote["TMDB v3 REST API<br/>Dio + Retrofit + Auth Interceptor"]
    Data --> Local[("Hive Local Boxes<br/>Watchlist & Cached Feeds")]
    Core["lib/core/<br/>cubits · entities · errors · models · network · utils"] -.-> FeatureLayer
    L10n["lib/l10n & lib/generated<br/>EN / AR Localization"] -.-> Presentation
```

---

## Features & Modules (`9` Features)

- **`home`:** Now Playing, Popular, Top Rated, and Upcoming movie feeds with Hive offline cache boxes (`now_playing_movies`, `popular_movies`, `top_rated_movies`, `upcoming_movies`).
- **`discover_movies`:** Genre-based movie browsing with localized genre labels, category search, and Hive category caching (`all_movies_categories`).
- **`movie_details`:** Full movie overview, budget/revenue stats, production companies, cast & crew credits, photo gallery (`photo_view`), and similar movie recommendations.
- **`movie_videos`:** In-app trailer and clip playback via `youtube_player_flutter`.
- **`movies_search`:** Debounced TMDB title search with pagination and offline handling.
- **`see_all_movies`:** Paginated category lists with `skeletonizer` / `shimmer` loading skeletons and local cache fallback.
- **`watch_list`:** Persistent local watchlist backed by Hive (`movies_watchlist`).
- **`settings`:** Light/Dark theme switching (`shared_preferences`) and **English / Arabic (LTR / RTL)** localization (`lib/l10n`, `lib/generated`).
- **`splash`:** Animated launch screen (`flutter_animate`, `lottie`).

---

## Tech Stack (`pubspec.yaml`)

| Category | Packages |
| --- | --- |
| **Framework & SDK** | `flutter`, Dart `>=3.4.0 <4.0.0`, `cupertino_icons` |
| **State Management** | `flutter_bloc ^8.1.5`, `bloc ^8.1.4`, `equatable ^2.0.5` |
| **Architecture & DI** | `get_it ^7.7.0`, `dartz ^0.10.1` |
| **Networking & Codegen** | `dio ^5.4.3+1`, `retrofit ^4.1.0`, `freezed_annotation ^2.4.1`, `json_annotation ^4.9.0`, `build_runner ^2.4.10`, `retrofit_generator ^8.1.0`, `freezed ^2.5.2`, `json_serializable ^6.8.0` |
| **Local Storage** | `hive ^2.2.3`, `hive_flutter ^1.1.0`, `hive_generator ^2.0.1`, `shared_preferences ^2.5.3` |
| **Media & UI** | `cached_network_image ^3.4.1`, `carousel_slider ^5.1.1`, `youtube_player_flutter ^9.0.1`, `photo_view ^0.15.0`, `flutter_rating_bar ^4.0.1`, `flutter_svg ^2.0.10+1`, `flutter_animate ^4.5.2`, `lottie ^3.3.1`, `shimmer ^3.0.0`, `skeletonizer ^2.1.0+1`, `responsive_navigation_bar ^5.0.2`, `font_awesome_flutter ^10.7.0`, `iconly ^1.0.1` |
| **Connectivity & Utilities** | `connectivity_plus ^7.0.0`, `internet_connection_checker_plus ^2.9.0`, `timeago ^3.6.1`, `url_launcher ^6.3.0`, `device_preview ^1.1.0` |
| **Localization & Tooling** | `flutter_localizations`, `intl ^0.20.2`, `intl_utils ^2.8.8`, `flutter_lints ^4.0.0`, `flutter_launcher_icons ^0.14.4`, `rename ^3.1.0` |

---

## Project Structure

```text
lib/
├── main.dart
├── core/
│   ├── cubits/          # LocaleCubit, ThemeCubit, NetworkCubit, MoviesModuleStates
│   ├── entities/        # Shared domain entities
│   ├── errors/          # Failures & network/cache exception mappers
│   ├── models/          # Shared JSON models
│   ├── network/         # Error models & network helpers
│   └── utils/           # app_constants.dart, app_helpers.dart, app_router.dart, enums.dart, service_locator.dart
├── features/
│   ├── discover_movies/
│   ├── home/
│   ├── movie_details/
│   ├── movie_videos/
│   ├── movies_search/
│   ├── see_all_movies/
│   ├── settings/
│   ├── splash/
│   └── watch_list/
├── generated/           # Generated l10n delegates
└── l10n/                # .arb translation resources (intl_en.arb, intl_ar.arb)
```

---

## Screenshots

<details>
<summary>View Movify App Screenshots (21 Screens)</summary>

<div align="center">
  <table>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-16-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 1" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-41-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 2" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-49-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 3" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-02-20_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 4" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-29-53_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 5" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-38-48_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 6" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-47-79_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 7" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-56-67_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 8" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-06-92_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 9" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-12-32_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 10" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-21-15_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 11" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-25-63_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 12" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-37-50_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 13" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-50-17_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 14" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-03-84_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 15" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-08-27_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 16" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-13-35_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 17" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-24-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 18" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-44-25_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 19" /></td>
      <td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-41-07-61_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 20" /></td>
    </tr>
    <tr>
      <td align="center"><img src="screenshots/Movify/Screenshot_2026-07-14-17-32-06-52_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="180" alt="Movify Screenshot 21" /></td>
      <td></td>
      <td></td>
      <td></td>
    </tr>
  </table>
</div>

</details>

---

## Getting Started

> **Security Note:** No TMDB credentials are committed in source control. Credentials are injected at compile/run time via Dart environment defines (`String.fromEnvironment`).

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Run with your TMDB API credentials**
   Obtain an API key from [themoviedb.org](https://www.themoviedb.org/settings/api) and pass it via `--dart-define`:
   ```bash
   flutter run \
     --dart-define=TMDB_API_KEY=your_tmdb_api_key \
     --dart-define=TMDB_ACCESS_TOKEN=your_tmdb_read_access_token
   ```
   *(For release builds, pass the same `--dart-define` flags to `flutter build apk` / `flutter build ios`.)*
3. **Run code generation (only if modifying Retrofit/Freezed/Hive/JSON models)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Analyze & run tests**
   ```bash
   flutter analyze
   flutter test
   ```

---

## Author

**Moatasem Nagy** — Mobile Software Engineer (Flutter · Dart · iOS & Android)  
[GitHub](https://github.com/Moatasem-Official) · [LinkedIn](https://www.linkedin.com/in/eng-moatasem-nagy/) · [moatasemnagy3@gmail.com](mailto:moatasemnagy3@gmail.com)
