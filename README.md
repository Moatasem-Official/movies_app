<div align="center">

<img src="assets/logo/Grey_Orange_Minimalist_Film_Production_Logo-removebg-preview.png"
     width="300"
     alt="Movify Logo"/>

# Movify | Movies App 🎬

### Flutter Movie Discovery Application

A modern Flutter application designed to provide a complete movie discovery experience, from exploring trending and popular titles to viewing detailed movie information and managing a personalized watchlist.

Built with **Flutter and Dart**, the project follows **Clean Architecture** and uses **BLoC / Cubit** for state management, with a focus on scalability, maintainability, performance, and responsive UI/UX.

<p>
  <strong>Flutter</strong> •
  <strong>Dart</strong> •
  <strong>Clean Architecture</strong> •
  <strong>BLoC / Cubit</strong> •
  <strong>Dio / Retrofit</strong> •
  <strong>Hive</strong>
</p>

</div>

## 📝 Description

**Movify** is a feature-rich Flutter application built for movie enthusiasts who want to discover, search, and explore movies through a clean and engaging interface.

The application allows users to explore **Now Playing, Popular, Top Rated, and Upcoming** movies, browse movies by genre, search for specific titles, and view detailed movie information including **overview, ratings, cast, crew, similar movies, images, and videos**.

Users can also maintain a personalized **Watchlist** with local storage support, switch between **Light and Dark themes**, and use the application in both **English and Arabic** with full **RTL / LTR** support.

The project was developed with a strong focus on **Clean Code, Clean Architecture, separation of concerns, reusable components, reliable state management, and a smooth user experience**.

## ✨ Features

- **🎬 Movie Discovery:** Explore Now Playing, Popular, Top Rated, and Upcoming movies.
- **🔎 Smart Search:** Search for movies with a responsive and user-friendly search experience.
- **🎭 Genre Filtering:** Browse and discover movies based on different genres.
- **📖 Movie Details:** View movie overview, ratings, genres, cast, crew, similar movies, images, and videos.
- **❤️ Watchlist:** Save favorite movies to a personalized local Watchlist using Hive.
- **🌍 Localization:** Full English and Arabic support with RTL / LTR layouts.
- **🌓 Theme Management:** Switch between Light and Dark modes with locally persisted preferences.
- **✨ Modern UI/UX:** Responsive layouts, smooth animations, carousel components, and skeleton loading states.
- **🌐 Network Handling:** Handle connectivity issues with dedicated error states and retry mechanisms.
- **⚡ Local Data:** Persist selected application data locally for a smoother and more reliable experience.

## 🛠️ Tech Stack & Architecture

- **Framework:** Flutter & Dart
- **Architecture:** Clean Architecture (Presentation, Domain, Data Layers)
- **State Management:** BLoC / Cubit (for predictable and robust state separation)
- **Networking:** Dio & Retrofit (for scalable REST API integration)
- **Local Storage:** Hive (NoSQL database for caching and offline Watchlist)
- **Dependency Injection:** GetIt
- **Image Handling:** Cached Network Image (for performance optimization)
- **Localization:** Intl package
- **UI Enhancements:** Skeletonizer, Carousel Slider, Flutter Animate

## 📸 App Screenshots

<details>
<summary><b>Click to expand and view screenshots</b></summary>
<br>

| | | |
|:---:|:---:|:---:|
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-37-16-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-37-41-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-37-49-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-38-02-20_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-38-29-53_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-38-38-48_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-38-47-79_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-38-56-67_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-06-92_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-12-32_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-21-15_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-25-63_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-37-50_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-39-50-17_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-40-03-84_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-40-08-27_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-40-13-35_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-40-24-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |
| <img src="screenshots/Movify/Screenshot_2025-11-18-15-40-44-25_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2025-11-18-15-41-07-61_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> | <img src="screenshots/Movify/Screenshot_2026-07-14-17-32-06-52_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250"> |

</details>

## 📁 Project Structure

```
.
├── lib
│   ├── core         # Core utilities, constants, exceptions, routing, and shared models
│   ├── features     # Feature-based folder structure (Clean Architecture)
│   │   ├── discover_movies
│   │   ├── home
│   │   ├── movie_details
│   │   ├── movie_videos
│   │   ├── movies_search
│   │   ├── see_all_movies
│   │   ├── settings
│   │   ├── splash
│   │   └── watch_list
│   ├── generated    # Auto-generated localization and model codes
│   └── main.dart    # Application entry point
```

## 🛠️ Development Setup

### Prerequisites
- Install [Flutter SDK](https://flutter.dev/docs/get-started/install)

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/Moatasem-Official/movies_app.git
   ```
2. Navigate to the project directory:
   ```bash
   cd movies_app
   ```
3. Get the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 👥 Contributing

Contributions are welcome! If you have any ideas, suggestions, or bug reports, feel free to open an issue or create a pull request.

1. **Fork** the repository
2. **Clone** your fork
3. **Create** a new branch: `git checkout -b feature/your-feature`
4. **Commit** your changes: `git commit -m 'Add some feature'`
5. **Push** to your branch: `git push origin feature/your-feature`
6. **Open** a Pull Request

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
