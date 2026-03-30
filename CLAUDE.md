# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Run the app
flutter run
flutter run -d <device_id>
flutter devices              # list available devices

# Build
flutter build apk            # Android
flutter build ios            # iOS
flutter build macos          # macOS

# Tests
flutter test                              # all tests
flutter test test/widget_test.dart        # single test file

# Lint / static analysis
flutter analyze

# Format
dart format lib/
```

## Stack

- **Navigation**: `go_router` — routes and redirect guards in `lib/core/router.dart`
- **State management**: `flutter_bloc` — one bloc per feature under `features/<name>/bloc/`
- **DI**: `provider` — all providers declared in `lib/core/di.dart`, injected at root via `buildDependencyTree()` in `lib/main.dart`
- **Persistence**: `shared_preferences` — accessed only through `SharedPrefsHelper`, never directly

## Architecture

Feature-based structure under `lib/`:

```
lib/
├── main.dart                    # Entry point: awaits SharedPreferences, calls buildDependencyTree, runs App
├── core/
│   ├── app.dart                 # Root widget: reads GoRouter from context, returns MaterialApp.router
│   ├── router.dart              # buildRouter() — GoRouter with redirect guards (onboarding → paywall → home)
│   ├── di.dart                  # buildDependencyTree() — wires SharedPrefsHelper, repos, router into MultiProvider
│   ├── theme/
│   │   ├── app_theme.dart       # ThemeData factory
│   │   └── app_colors.dart      # Color constants
│   ├── constants/
│   │   └── app_constants.dart   # AppRoutes (route paths), AppPrefsKeys (SharedPrefs keys)
│   └── utils/
│       └── shared_prefs_helper.dart  # Typed wrapper around SharedPreferences instance
└── features/
    ├── onboarding/
    │   ├── data/
    │   │   └── onboarding_repository.dart   # isComplete() / markComplete()
    │   ├── bloc/                # OnboardingBloc, OnboardingEvent, OnboardingState
    │   ├── pages/
    │   │   └── onboarding_page.dart         # Creates BlocProvider; navigates to /paywall on success
    │   └── widgets/
    │       ├── onboarding_step_view.dart
    │       └── onboarding_progress_dots.dart
    ├── paywall/
    │   ├── data/
    │   │   └── paywall_repository.dart      # hasPurchased() / markPurchased()
    │   ├── bloc/                # PaywallBloc, PaywallEvent, PaywallState
    │   ├── pages/
    │   │   └── paywall_page.dart            # Creates BlocProvider; navigates to /home on success
    │   └── widgets/
    │       ├── paywall_product_tile.dart
    │       └── paywall_restore_button.dart
    └── home/
        ├── bloc/                # HomeBloc, HomeEvent, HomeState
        ├── pages/
        │   └── home_page.dart
        └── widgets/
            └── home_content.dart
```

## Navigation flow

```
launch
  └─ redirect guard in router.dart
       ├─ onboarding not complete  →  /onboarding
       ├─ not purchased            →  /paywall
       └─ both done                →  /home
```

After completing onboarding, the bloc calls `context.go(AppRoutes.paywall)`.
After purchase, the bloc calls `context.go(AppRoutes.home)`.
Re-launching the app re-runs the redirect; flags persisted in SharedPreferences keep the user on `/home`.

## DI rules

- Repositories and `GoRouter` are provided globally via `MultiProvider` in `di.dart`.
- **Blocs are NOT in `di.dart`**. Each page creates its own `BlocProvider` so bloc lifetime is scoped to the screen.
- Pages access repositories via `context.read<XRepository>()` inside `BlocProvider.create`.

## Conventions

| Concern | Pattern |
|---|---|
| Files | `snake_case.dart` |
| Classes | `UpperCamelCase` |
| Bloc events | Verb phrase — `OnboardingCompleted`, `PurchaseRequested` |
| Bloc states | Noun/adjective — `OnboardingInitial`, `PaywallSuccess` |
| Pages | `_page.dart` suffix |
| Repositories | `_repository.dart` suffix |
| Bloc states | Extend `Equatable`, immutable `final` fields |
| No barrel files | Import directly from the source file |

Linting uses `flutter_lints` (configured in [analysis_options.yaml](analysis_options.yaml)).
