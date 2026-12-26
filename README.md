<div align="center">
  <img src="./assets/repo-banner.svg" alt="Movify — Movies App Banner" width="100%" />
  <br /><br />
  <img src="assets/logo/Grey_Orange_Minimalist_Film_Production_Logo-removebg-preview.png" width="220" alt="Movify Logo"/>
</div>

# Movify — Movies Discovery App

**Movify** is a Flutter movie discovery application structured with **Feature-First Clean Architecture**, **BLoC / Cubit**, **Dio + Retrofit**, **GetIt** dependency injection, and **Hive** offline caching against the **TMDB API**.

---

## Architecture Overview

```mermaid
flowchart LR
    UI["Presentation<br/>Screens · Widgets · Cubits"] --> Domain["Domain<br/>Entities · Use Cases · Repo Contracts"]
    Domain --> Data["Data<br/>Models · Repo Impl · Remote & Local Sources"]
    Data --> Remote["TMDB REST API<br/>Dio + Retrofit"]
    Data --> Local[("Hive Boxes<br/>Watchlist & Cached Feeds")]
```

---

## Features & Modules (`9` Features)

- **`home`:** Now Playing, Popular, Top Rated, and Upcoming carousels with Hive local cache boxes (`now_playing_movies`, `popular_movies`, `top_rated_movies`, `upcoming_movies`).
- **`discover_movies`:** Genre-based movie discovery (`all_movies_categories`) and category filtering.
- **`movie_details`:** Full movie overview, ratings, cast & crew credits, photo gallery (`photo_view`), and similar recommendations.
- **`movie_videos`:** In-app trailer playback via `youtube_player_flutter`.
- **`movies_search`:** Fast debounced title search.
- **`see_all_movies`:** Paginated category lists with `skeletonizer` / `shimmer` loading states.
- **`watch_list`:** Persistent local watchlist backed by Hive (`movies_watchlist`).
- **`settings`:** Dynamic Light/Dark theme switching and **English / Arabic (RTL/LTR)** localization (`lib/l10n`, `lib/generated`).
- **`splash`:** Animated entry screen (`flutter_animate`, `lottie`).

---

## Tech Stack

| Layer | Technologies |
| --- | --- |
| **Framework & SDK** | Flutter, Dart `>=3.4.0 <4.0.0` |
| **Architecture & DI** | Feature-First Clean Architecture, `get_it`, `dartz` |
| **State Management** | `flutter_bloc`, `bloc`, `equatable` |
| **Networking & Codegen** | `dio`, `retrofit`, `freezed`, `json_serializable`, `build_runner` |
| **Local Storage** | `hive`, `hive_flutter`, `shared_preferences` |
| **Media & UX** | `youtube_player_flutter`, `cached_network_image`, `carousel_slider`, `photo_view`, `skeletonizer`, `shimmer` |
| **Connectivity & i18n** | `connectivity_plus`, `internet_connection_checker_plus`, `flutter_localizations`, `intl_utils` |

---

## Project Structure

```text
lib/
├── core/
│   ├── cubits/          # Shared cubits (LocaleCubit, ThemeCubit, NetworkCubit, MoviesModuleStates)
│   ├── entities/        # Shared domain entities
│   ├── errors/          # Failures & network/cache exception mappers
│   ├── models/          # Shared JSON models
│   ├── network/         # Error models & network infrastructure
│   └── utils/           # app_constants.dart, app_router.dart, service_locator.dart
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
└── l10n/                # .arb translation resources (EN / AR)
```

---

## Screenshots

<table>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-16-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 1"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-41-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 2"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-37-49-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 3"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-02-20_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 4"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-29-53_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 5"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-38-48_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 6"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-47-79_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 7"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-38-56-67_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 8"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-06-92_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 9"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-12-32_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 10"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-21-15_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 11"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-25-63_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 12"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-37-50_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 13"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-39-50-17_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 14"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-03-84_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 15"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-08-27_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 16"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-13-35_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 17"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-24-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 18"/></td>
</tr>
<tr>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-40-44-25_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 19"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2025-11-18-15-41-07-61_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 20"/></td>
<td align="center"><img src="screenshots/Movify/Screenshot_2026-07-14-17-32-06-52_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="220" alt="Movify Screenshot 21"/></td>
</tr>
</table>

---

## Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Configure TMDB credentials**
   Provide your own TMDB API key / read access token in `lib/core/utils/app_constants.dart`.
3. **Run code generation (if modifying models/API clients)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Run & test**
   ```bash
   flutter run
   flutter test
   ```

---

## Author

**Moatasem Nagy** — Mobile Software Engineer ([GitHub](https://github.com/Moatasem-Official) · [LinkedIn](https://www.linkedin.com/in/eng-moatasem-nagy/))
