<div align="center">
  <img src="assets/logo/Grey_Orange_Minimalist_Film_Production_Logo-removebg-preview.png" alt="Movify Logo" width="500"/>
</div>

<h1 align="center">Movify | Movies App 🎬</h1>
<p align="center">A comprehensive Flutter application for movie enthusiasts, built with Clean Architecture, BLoC, and modern UI/UX practices.</p>

## 📝 Description

Movify is a robust and visually stunning Flutter-based application designed to provide a seamless and engaging movie browsing experience. Whether you're looking for the latest releases, top-rated classics, or trending blockbusters, Movify has it all. It allows users to explore movies by genre, search intelligently, view detailed movie information (including cast, crew, ratings, and trailers), and maintain a personalized Watchlist locally.

This project was built emphasizing **Clean Code**, **Clean Architecture**, and high performance using state-of-the-art Flutter packages.

## ✨ Features

- **Explore Movies:** Browse Now Playing, Popular, Top Rated, and Upcoming movies effortlessly.
- **In-Depth Details:** View comprehensive details including plot overview, cast & crew, similar movies, and high-quality image galleries.
- **Smart Search:** Real-time, responsive search functionality to find your favorite movies instantly.
- **Genres Filtering:** Discover movies customized to specific categories like Action, Comedy, Drama, and more.
- **Watchlist (Offline Support):** Save movies to a personal watchlist using local database storage (Hive) for offline access.
- **Localization:** Full support for both **English** and **Arabic** (RTL & LTR) for a global audience.
- **Theming:** Seamless toggling between **Dark** and **Light** modes, with preferences saved locally.
- **Modern UI/UX:** Sleek, responsive design utilizing micro-animations, skeleton loaders, and intuitive navigation.
- **Network Handling:** Custom alerts and screens when internet connectivity is lost, complete with retry mechanisms.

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
