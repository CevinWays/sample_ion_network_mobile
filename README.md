# ION Network Mobile

ION Network Mobile Application built with Flutter following **Clean Architecture** principles.

## 🏛 Project Structure

The project follows a layered architecture (Domain, Data, Presentation) to ensure separation of concerns and testability. [Reference Clean Architecture](https://github.com/adryanev/flutter-mobile-clean-architecture-template/tree/master)

```text
lib/
├── app/                  # Application-wide configurations
│   ├── router/           # GoRouter configuration
│   ├── theme/            # Centralized app theme configuration
│   └── view/             # Root app widget (MaterialApp)
├── core/                 # Shared core logic and infrastructure
│   ├── config/           # AppConfig — type-safe env access via dotenv
│   ├── di/               # Dependency injection module registration
│   ├── domain/           # Base domain layer (Failure, UseCase)
│   ├── extensions/       # BuildContext extensions
│   ├── local/            # Local storage infrastructure
│   │   ├── hive/         # HiveStorage — fast key-value (session, settings, cache)
│   │   └── sqflite/      # AppDatabase — relational SQL (complex data, migrations)
│   ├── network/          # Network infrastructure
│   │   └── interceptors/ # Dio interceptors (auth, logging)
│   └── utils/            # Constants, environment, format helpers
├── features/             # Feature-first modules
│   ├── splash/           # Splash feature (data/domain/presentation)
│   └── home/             # Home feature (presentation)
├── shared/               # Shared components and cross-feature state
│   ├── flash/            # Global flash/snackbar cubit
│   └── theme/            # Theme state + persistence (cubit + repository)
├── l10n/                 # Localization files (ARB and generated classes)
├── bootstrap.dart        # App bootstrap (binding, DI, BlocObserver, runApp)
├── injector.dart         # DI initialization entry point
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
- **Local Persistence:** `shared_preferences`
- **Fast Key-Value Storage:** `hive` (session, settings, cache)
- **Relational Database:** `sqflite` (complex/structured data)
- **Environment Config:** `flutter_dotenv` (per-environment `.env` files)
- **HTTP Client:** `dio` (interceptors, auth, logging)

## 🎨 Theme System

### Light / Dark / System

- `ThemeCubit` manages active `ThemeMode` (`light`, `dark`, `system`)
- `ThemeRepository` stores user preference in Hive (`settings` box)
- `AppTheme` centralizes light and dark `ThemeData` with component themes
- `MaterialApp` uses `theme`, `darkTheme`, and `themeMode` from state
- Home page includes a theme toggle button (cycles: `light -> dark -> system`)

### Custom Colors (`AppColors`)

Custom color tokens are defined as a `ThemeExtension` in `app_colors.dart`, so they automatically adapt to light/dark mode and support smooth lerp transitions.

Available tokens:

| Token | Light | Dark | Usage |
|---|---|---|---|
| `success` | `#16A34A` | `#4ADE80` | Positive state, confirmation |
| `warning` | `#F59E0B` | `#FBBF24` | Caution, attention needed |
| `danger` | `#DC2626` | `#F87171` | Error, destructive action |
| `info` | `#2563EB` | `#60A5FA` | Informational, neutral highlight |
| `textPrimary` | dark gray | white | Main body text |
| `textSecondary` | medium gray | light gray | Labels, captions |
| `textDisabled` | light gray | dark gray | Disabled/placeholder |
| `backgroundCard` | white | dark surface | Card, sheet, dialog |
| `backgroundPage` | light gray | dark background | Scaffold background |
| `border` / `divider` | gray-200 | gray-700 | Borders, dividers |

**Access via context extension:**

```dart
// Custom colors
Container(color: context.appColors.success);
Text('Label', style: TextStyle(color: context.appColors.textSecondary));

// ColorScheme (Material standard)
Icon(Icons.star, color: context.colorScheme.primary);

// TextTheme
Text('Title', style: context.textTheme.titleMedium);
```

**Adding a new custom color:**

1. Add the property to `AppColors` class
2. Define values in `AppColors.light` and `AppColors.dark`
3. Add to `copyWith()` and `lerp()` methods
4. Use via `context.appColors.yourNewColor`

### Component Themes

`AppTheme` pre-configures these components so they look consistent without manual styling:

- **AppBar** — centered title, no elevation, custom text style
- **ElevatedButton** — rounded corners (12), consistent padding
- **OutlinedButton** — rounded corners, primary border
- **TextButton** — primary color, consistent text style
- **Card** — no elevation, border, rounded corners (16)
- **TextField** — filled, rounded, adaptive border colors
- **Divider** — uses custom divider color

Theme-related files:

- `lib/app/theme/app_theme.dart` — ThemeData builder with component themes
- `lib/app/theme/app_colors.dart` — Custom color tokens (ThemeExtension)
- `lib/shared/theme/data/repositories/theme_repository.dart`
- `lib/shared/theme/presentation/blocs/cubit/theme_cubit.dart`

## 🔐 Environment Config & Network

### Environment Files (`.env`)

Each environment loads its own `.env` file automatically via `bootstrap.dart`:

| Entry point | Env file loaded |
|---|---|
| `main_development.dart` | `.env.development` |
| `main_staging.dart` | `.env.staging` |
| `main_production.dart` | `.env.production` |

Available variables (see `.env.example`):

| Key | Description |
|---|---|
| `BASE_URL` | API base URL for Dio |
| `APP_NAME` | Application display name |
| `ENABLE_LOGGING` | `true` / `false` — enable Dio request/response logging |

Access via `AppConfig` (type-safe, injectable):

```dart
final config = getIt<AppConfig>();
print(config.baseUrl);       // https://dev-api.ionnetwork.com
print(config.enableLogging);  // true
```

### Dio & Auth Interceptor

Dio is pre-configured with:

- **Base URL** from `.env` (`AppConfig.baseUrl`)
- **AuthInterceptor** — automatically injects `Authorization: Bearer <token>` from Hive session storage on every request
- **LogInterceptor** — logs request/response via `dart:developer` (only when `ENABLE_LOGGING=true`)
- **401 handling** — clears session on unauthorized response

Store/retrieve tokens via `HiveStorage`:

```dart
final storage = getIt<HiveStorage>();

// After login — save token
await storage.putSession('access_token', jwt);

// AuthInterceptor auto-injects on all subsequent requests

// Logout — clear all session data
await storage.clearSession();
```

Token keys are defined in `AuthKeys` (`lib/core/network/interceptors/auth_interceptor.dart`).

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

2. Setup environment files:

```bash
cp .env.example .env.development
cp .env.example .env.staging
cp .env.example .env.production
```

Edit each `.env` file with the correct values for that environment.

3. Install dependencies:

```bash
flutter pub get
```

4. Generate code (Localizations & Injectable):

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

## 💾 Local Storage

The project uses two complementary local storage solutions, each optimized for different use cases.

### Hive — Fast Key-Value Storage

Use `HiveStorage` (via `getIt<HiveStorage>()`) for data that needs fast read/write and has a simple key-value structure: session tokens, user preferences, lightweight caches.

```dart
final storage = getIt<HiveStorage>();

// Session — tokens, auth state
await storage.putSession('access_token', 'eyJhbGci...');
final token = storage.getSession<String>('access_token');
await storage.clearSession(); // logout

// Settings — user preferences
await storage.putSetting('language', 'id');

// Cache — temporary data
await storage.putCache('home_banner', jsonEncode(data));
await storage.clearCache();
```

Three pre-configured boxes: `session`, `settings`, `cache`. Add more in `HiveBoxes`.

### sqflite — Relational Database

Use `AppDatabase` (via `getIt<AppDatabase>()`) for complex, structured, or relational data: transaction history, offline-first content, data that needs SQL queries.

```dart
final appDb = getIt<AppDatabase>();
final db = await appDb.database;

// Query
final rows = await db.query('users', where: 'active = ?', whereArgs: [1]);

// Insert
await db.insert('users', {'name': 'Budi', 'email': 'budi@ion.id'});
```

Migrations are version-based in `AppDatabase._migrations`. Add new tables/columns by incrementing `_version` and adding a new migration entry.

### When to Use Which

| Criteria | Hive | sqflite |
|---|---|---|
| Data shape | Key-value, primitives, simple maps | Rows/columns, relations, complex queries |
| Access pattern | Direct get/put by key | SQL queries, joins, aggregations |
| Examples | Token, theme pref, feature flags | Transaction log, user profiles, chat messages |
| Performance | Blazing fast read/write | Optimized for complex queries |

## 🧩 Adding New Features

Follow the Data-Domain-Presentation pattern for new features and run `build_runner` to refresh the dependency graph.
