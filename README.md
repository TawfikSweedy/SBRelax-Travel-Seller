# Sb Relax And Travel Seller

Flutter seller application built with Feature-First Clean Architecture, BLoC, GetIt, GoRouter, and Dio, supporting English and Arabic (full RTL) with a light-only theme.

## Folder Structure

```text
lib/
├── main.dart                     # Default flavor entry point
├── main_dev.dart                 # Development flavor entry point
├── main_staging.dart             # Staging flavor entry point
├── main_production.dart          # Production flavor entry point
├── app/
│   ├── app.dart                  # ScreenUtilInit -> LocaleCubit -> MaterialApp.router
│   ├── app_router.dart           # GoRouter routes & TalkerRouteObserver
│   ├── app_theme.dart            # Light-only Material 3 theme
│   ├── bootstrap.dart            # Error hooks, TalkerBlocObserver, DI init
│   └── bloc/locale_cubit.dart    # Persisted en / ar locale state
├── core/
│   ├── constants/                # AppAssets, AppColors, AppConstants
│   ├── di/                       # GetIt service locator (injection_container.dart)
│   ├── error/                    # Exceptions, Failures, Result<T>
│   ├── extensions/               # BuildContext helpers
│   ├── network/                  # ApiEndpoints, DioClient, interceptors
│   ├── observability/            # TalkerService
│   └── storage/                  # Local (SharedPreferences) & Secure storage
├── features/
│   ├── splash/                   # Initial launch screen
│   └── main_tab_bar/             # App shell (Home, Orders, More with language switch)
├── l10n/                         # ARB localization files (en, ar)
└── shared/
    └── widgets/                  # AppBackButton, CustomButton, CustomTextField, CustomDropdown, LoadingView, ErrorView
```

## Running Flavors

```bash
# Default
flutter run

# Development
flutter run -t lib/main_dev.dart

# Staging
flutter run -t lib/main_staging.dart

# Production
flutter run -t lib/main_production.dart
```

## Changing the Backend Base URL

All API base URLs and endpoint paths are centralized in `lib/core/network/api_endpoints.dart`:

- `ApiEndpoints.defaultBaseUrl` (default & production)
- `ApiEndpoints.devBaseUrl` (development)
- `ApiEndpoints.stagingBaseUrl` (staging)
- `ApiEndpoints.imageBaseUrl` (media base URL)

## Localization

After editing `lib/l10n/app_en.arb` or `lib/l10n/app_ar.arb`, regenerate localizations:

```bash
flutter gen-l10n
```

## Release Builds

- Android (`android/key.properties` must be configured for release signing):
  ```bash
  flutter build appbundle --release -t lib/main_production.dart
  ```
- iOS:
  ```bash
  flutter build ipa --release -t lib/main_production.dart
  ```
