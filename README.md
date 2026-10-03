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

---

## ✨ Features

- 🏠 **Home** – Discover trending, popular, and now-playing movies
- 🔍 **Search** – Fast and responsive movie search
- 🎞️ **Movie Details** – Full information including overview, rating, genres, and cast
- ▶️ **Movie Videos** – Watch trailers and related videos
- 📋 **See All Movies** – Browse complete lists of movies by category
- ❤️ **Watchlist** – Save movies to watch later (local storage)
- 🌐 **Multi-language Support** – Localization with English & Arabic
- ⚙️ **Settings** – Theme and language preferences
- 🚀 **Splash Screen** – Smooth app launch experience
- 📶 **Network Handling** – Proper handling of internet connectivity and reconnection

---

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| **Framework** | Flutter |
| **Language** | Dart |
| **Architecture** | Clean Architecture (Feature-first) |
| **State Management** | BLoC / Cubit |
| **Networking** | Dio + Retrofit |
| **Local Storage** | Hive + Shared Preferences |
| **Dependency Injection** | GetIt |
| **Data & Code Generation** | Freezed + JSON Serializable + build_runner |
| **Functional Programming** | Dartz |
| **Localization** | Flutter Intl / intl_utils |
| **Image Handling** | Cached Network Image |
| **Network Monitoring** | Connectivity Plus + Internet Connection Checker |
| **Video Playback** | YouTube Player |
| **UI & Animations** | Flutter Animate + Lottie |
| **Loading States** | Skeletonizer + Shimmer |
| **UI Components** | Carousel Slider + Photo View |
| **Responsive Development** | Device Preview + Responsive Navigation Bar |

---

## 🏗️ Architecture

Movify follows **Clean Architecture** principles with a clear separation of concerns:

- **Presentation Layer** → UI (Screens + Widgets) + Cubits
- **Domain Layer** → Entities + Use Cases + Repository Interfaces
- **Data Layer** → Models + Data Sources (Remote/Local) + Repository Implementations

The project uses a **Feature-first** structure, making each feature independent and scalable.

---

## 📁 Project Structure

```text
lib/
├── core/
│   ├── cubits/          # Shared Cubits (Network, Theme, Locale...)
│   ├── entities/        # Shared domain entities
│   ├── errors/          # Failures & Exception handling
│   ├── models/          # Shared data models
│   ├── network/         # Dio client, API endpoints, interceptors
│   └── utils/           # Helpers, constants, extensions
│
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
│
├── generated/           # Auto-generated localization files
├── l10n/                # Localization resources (.arb files)
└── main.dart
```

### 📂 Main Directories

- `core/cubits/` — Shared Cubits used across different parts of the application  
- `core/entities/` — Shared domain entities  
- `core/errors/` — Shared error and failure handling  
- `core/models/` — Shared data models  
- `core/network/` — Networking and API-related infrastructure  
- `core/utils/` — Common utilities and reusable helpers  
- `features/` — Feature-based modules containing the application's movie functionality  
- `generated/` — Automatically generated localization files  
- `l10n/` — Localization resources  
- `main.dart` — Application entry point  

---

## 📸 Screenshots

<table>
<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-37-16-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-37-41-94_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-37-49-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-38-02-20_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-38-29-53_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-38-38-48_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-38-47-79_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-38-56-67_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-06-92_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-12-32_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-21-15_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-25-63_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-37-50_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-39-50-17_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-40-03-84_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-40-08-27_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-40-13-35_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-40-24-42_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>

<tr>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-40-44-25_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2025-11-18-15-41-07-61_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
<td align="center">

<img src="screenshots/Movify/Screenshot_2026-07-14-17-32-06-52_ffb24771ffbe79e76e53d8f0c00c36e0.jpg" width="250">

</td>
</tr>
</table>

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (latest stable)
- Dart SDK
- Android Studio / VS Code
- A TMDB API Key → [Get one here](https://www.themoviedb.org/settings/api)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/your-username/movify.git
cd movify
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Configure API Key**

Create a file or update the constants file with your TMDB API key:

```dart
// Example location: lib/core/network/api_constants.dart
const String apiKey = 'YOUR_TMDB_API_KEY';
const String baseUrl = 'https://api.themoviedb.org/3';
```

4. **Generate code** (if needed)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

5. **Run the app**
```bash
flutter run
```

---

## 🔑 API Configuration

This project uses **The Movie Database (TMDB) API**.

1. Create an account on [TMDB](https://www.themoviedb.org/)
2. Go to Settings → API → Request an API Key
3. Add the key in the appropriate constants/network file
4. Never commit your real API key to a public repository

---

## 🧪 Testing

The project includes a `test/` folder.

Run tests with:

```bash
flutter test
```

---

## 📦 Build

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

---

## 🤝 Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

**Moatasem Nagy Helal**  
Flutter Developer | Mobile Application Developer

- GitHub: [Moatasem-Official](https://github.com/Moatasem-Official)
- LinkedIn: [eng-moatasem-nagy](https://www.linkedin.com/in/eng-moatasem-nagy)

---

## ⭐ Support

If you found this project useful, please consider giving it a ⭐ on GitHub!
```

