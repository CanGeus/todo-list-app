# To-Do List App 📝

A modern, minimalist, and offline-first To-Do List application built with Flutter. This app helps users organize their daily tasks efficiently with local data persistence and smart notifications.

## ✨ Features

- **Offline-First**: All data is stored locally on your device using Hive.
- **Smart Notifications**: Automatically get reminded at 9:00 AM on the day your task is due.
- **Task Management**:
  - Create tasks with titles, descriptions, due dates, and priorities.
  - Sort tasks by Date or Priority.
  - Filter tasks by status (All, Pending, Completed).
  - Real-time search functionality.
- **Modern UI/UX**:
  - Clean and minimalist Material 3 design.
  - Support for **Dark Mode** and Light Mode.
  - Swipe-to-delete gesture for quick task removal.
  - Custom priority badges for visual clarity.
- **Performance**: Lightweight and fast, designed for a smooth user experience.

## 🚀 Tech Stack

- **Framework**: [Flutter](https://flutter.dev/)
- **Language**: [Dart](https://dart.dev/)
- **Local Database**: [Hive](https://pub.dev/packages/hive) (NoSQL)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Notifications**: [Flutter Local Notifications](https://pub.dev/packages/flutter_local_notifications)
- **Fonts**: [Google Fonts (Poppins)](https://fonts.google.com/specimen/Poppins)

## 📦 Project Structure

```text
lib/
├── models/      # Data models & Hive adapters
├── providers/   # State management (Task & Theme)
├── screens/     # Application screens (Home, Add/Edit, Splash)
├── services/    # Business logic (Hive & Notifications)
└── widgets/     # Reusable UI components
```

## 🛠️ Getting Started

### Prerequisites

- Flutter SDK (Latest Stable)
- Android Studio / VS Code
- Android SDK (for Android build)

### Installation

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   ```

2. **Navigate to the project directory**:
   ```bash
   cd to_do_list
   ```

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Generate Hive adapters**:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

5. **Run the app**:
   ```bash
   flutter run
   ```

## 📱 Build Android (APK)

To generate a release APK:
```bash
flutter build apk --release
```
The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
