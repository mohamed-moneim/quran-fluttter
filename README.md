<div align="center">

# 📖 Quran Flutter (القرآن الكريم)
### Cross-Platform Mobile Application built with Flutter & Clean Architecture

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev/)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2F%20Layered-blueviolet?style=for-the-badge)](https://flutter.dev)
[![State Management](https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-02569B?style=for-the-badge)](https://pub.dev/packages/flutter_bloc)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-brightgreen?style=for-the-badge&logo=android)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

<br/>

**Quran Flutter** is a production-grade, feature-packed Islamic application engineered using **Flutter** and **Dart**. The project emphasizes clean software architecture, offline-first data caching, asynchronous audio streaming, native background execution, and responsive RTL layout rendering.

[Technical Architecture](#-architecture--design-patterns) • [Key Engineering Features](#-key-engineering-features) • [Tech Stack](#-tech-stack--libraries) • [Data Flow](#-data--state-management-flow) • [Local Setup](#-installation--local-setup)

---

</div>

<br/>

## 🎯 Technical Overview

Developing a full-fledged Quran application requires tackling specific mobile engineering challenges: handling large text payloads (604 pages / 114 Surahs), managing real-time audio playback streams across app lifecycle states, supporting complex Arabic typography (Uthmani script), and executing background prayer time algorithms.

This codebase demonstrates:
- **Clean Architecture Principles:** Strict decoupling of Data, Domain, and Presentation layers.
- **Predictable State Management:** Event-driven architecture using **BLoC / Cubit** patterns.
- **Efficient Resource Usage:** Off-loading heavy JSON parsing to isolate threads (`compute`) and implementing lazy-loading list viewports.
- **Offline Resilience:** Local persistence engine using SQLite/Hive for instant page retrieval and bookmark management without network reliance.

<br/>

## 🏗️ Architecture & Design Patterns

The repository adheres to a modular Clean Architecture structure to keep the codebase maintainable, scalable, and unit-testable.

```text
lib/
├── core/                   # Shared utilities, constants, platform channels & themes
│   ├── network/            # HTTP client wrappers, interceptors & error handling
│   ├── services/           # Background audio player, location & notification services
│   ├── theme/              # Material 3 tokens, light/dark themes, and Arabic fonts
│   └── utils/              # Extension methods, formatters, and helpers
├── data/                   # Data Layer
│   ├── datasources/        # Remote API endpoints & local storage (SQLite/Hive)
│   ├── models/             # DTOs with toJson/fromJson serializers
│   └── repositories/       # Concrete implementation of domain interfaces
├── domain/                 # Domain Layer (Pure Dart, no Flutter dependencies)
│   ├── entities/           # Core business entities (Surah, Ayah, Reciter, Tafseer)
│   ├── repositories/       # Abstract repository interfaces
│   └── usecases/           # Isolated business logic operations
└── presentation/           # Presentation Layer
    ├── controllers/        # BLoC / Cubit state containers
    ├── views/              # UI screens & page views (Mushaf, Audio, Search, Azkar)
    └── widgets/            # Reusable atomic UI components

```

### Key Software Principles Applied:

1. **SOLID Principles:** Single Responsibility Principle across use cases; Dependency Inversion via interface abstractions.
2. **Repository Pattern:** Decouples UI layers from raw data sources (API vs Local DB).
3. **Dependency Injection (DI):** Managed via `get_it` service locator for runtime instance management and mock testing.

## ⚡ Key Engineering Features

### 1. High-Performance Mushaf Renderer

* Custom pagination engine rendering full Quranic pages with optimized memory reuse (`ListView.builder` / `PageView.builder`).
* Support for bookmarking, page position persistence, and text highlight synchronizations.

### 2. Audio Streaming & Background Services

* Asynchronous stream handling for audio recitations with play, pause, seek, and background notification controls (`just_audio` / `audio_service`).
* Inter-process communication via platform channels to keep audio playing when the app is minimized or the screen is locked.

### 3. Prayer Times & Qibla Calculations

* Offline mathematical calculation algorithms (`adhan`) for precise prayer schedules based on GPS coordinates.
* Native device sensor integration (magnetometer & accelerometer) for Qibla direction rendering.

### 4. RTL & Arabic Typography Engine

* Native Right-to-Left (RTL) layout optimization.
* Custom font rendering engines tuned for Uthmani scripts without visual overlap or layout shift on varied pixel densities.

## 🛠️ Tech Stack & Libraries

| Category | Technology / Library | Usage |
| --- | --- | --- |
| **Language** | [Dart 3.x](https://dart.dev/) | Strongly typed null-safe language foundation |
| **Framework** | [Flutter 3.x](https://flutter.dev/) | Cross-platform UI engine |
| **State Management** | `flutter_bloc` / `cubit` | Predictable state updates & event separation |
| **Service Locator** | `get_it` | Dependency Injection container |
| **Network Layer** | `http` / `dio` | RESTful API integration for recitations & Tafseer |
| **Local Database** | `hive` / `sqflite` | High-speed local caching & key-value storage |
| **Audio Engine** | `just_audio` + `audio_service` | Background audio playback & lock-screen media controls |
| **Location & Math** | `geolocator` + `adhan` | Astronomical calculations & device coordinates |

## 📊 Data & State Management Flow

```text
[ User Action / UI Trigger ]
            │
            ▼
     [ BLoC / Cubit ] ──(Emits Loading State)──► [ UI Updates Viewport ]
            │
            ▼
       [ Use Case ]
            │
            ▼
  [ Repository Interface ]
      /           \
     /             \
[ Local DB ]    [ Remote API ]
(Cache Hit)      (Cache Miss)
     \             /
      \           /
 [ Model -> Entity Mapping ]
            │
            ▼
[ Return Either<Failure, Data> ]
            │
            ▼
     [ BLoC / Cubit ] ──(Emits Success/Error State)──► [ UI Renders Final View ]

```

## 💻 Installation & Local Setup

### Prerequisites

* **Flutter SDK:** `>= 3.0.0`
* **Dart SDK:** `>= 3.0.0`
* **IDE:** VS Code or Android Studio with Flutter/Dart plugins installed.

### Build Instructions

```bash
# 1. Clone the repository
git clone [https://github.com/mo-abouelsaad/quran-fluttter.git](https://github.com/mo-abouelsaad/quran-fluttter.git)

# 2. Change directory
cd quran-fluttter

# 3. Fetch dependencies
flutter pub get

# 4. Generate code assets / models (if code generation is used)
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Run debug mode on connected device/emulator
flutter run

```

## 👨‍💻 Author

**Mohamed Abouelsaad** — Mobile Software Engineer

* **GitHub:** [@mo-abouelsaad](https://www.google.com/search?q=https://github.com/mo-abouelsaad)
* * **Live App:** [Google Drive Linke Link](https://drive.google.com/file/d/1Yll5egFmSAmmeL7Rokp7bPefGC6aUwCA/view)

* **Email:** `mohamed.abouelsaad1@gmail.com`
* **Live App:** [APKPure Download Link]([(https://drive.google.com/file/d/1Yll5egFmSAmmeL7Rokp7bPefGC6aUwCA/view]))

---
