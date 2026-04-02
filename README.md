# ION Network Mobile

ION Network Mobile Application built with Flutter following **Clean Architecture** principles.

## 🏛 Project Structure

The project follows a layered architecture (Domain, Data, Presentation) to ensure separation of concerns and testability. [Reference Clean Architecture](https://github.com/adryanev/flutter-mobile-clean-architecture-template/tree/master)

```text
lib/
├── app/               # Application-wide configurations (Router, Root App)
│   ├── router/        # GoRouter configuration
│   └── view/          # Main application widget
├── core/              # Shared core logic and infrastructures
│   ├── di/            # Dependency Injection modules
│   ├── domain/        # Base Domain classes (Failure, UseCase)
│   ├── extensions/    # BuildContext extensions
│   └── utils/         # Constants, Environtments, and formats
├── features/          # Feature-based modules (feature-first approach)
│   └── home/          # Example Home feature
├── shared/            # Shared components and common logic (e.g., Flash/Snackbar)
├── l10n/              # Localization files (ARB and generated classes)
├── bootstrap.dart     # Application bootstrap logic
├── injector.dart      # DI initialization entry point
├── main_development.dart # Development entry point
├── main_staging.dart     # Staging entry point
└── main_production.dart  # Production entry point
```

## 🛠 Tech Stack

- **State Management:** `flutter_bloc`
- **Navigation:** `go_router`
- **Dependency Injection:** `get_it` & `injectable`
- **Responsive UI:** `flutter_screenutil`
- **Typography:** `google_fonts` (Poppins)
- **Error Handling:** `dartz` (Either type)
- **Value Equality:** `equatable`
- **Localization:** `flutter_localizations`

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>= 3.3.0)
- Dart SDK

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd ion_network_mobile
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Generate code (Localizations & Injectable):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

### Running the App

Run the application based on the target environment:

- **Development:**
  ```bash
  flutter run --target lib/main_development.dart
  ```
- **Staging:**
  ```bash
  flutter run --target lib/main_staging.dart
  ```
- **Production:**
  ```bash
  flutter run --target lib/main_production.dart
  ```

## 🧩 Adding New Features

Follow the Data-Domain-Presentation pattern for new features and run `build_runner` to refresh the dependency graph.
