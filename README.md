# purchase_test

Flutter app with onboarding, paywall, and home screen.

## Stack

| Concern | Package |
|---|---|
| Navigation | `go_router` |
| State management | `flutter_bloc` |
| Dependency injection | `provider` |
| Persistence | `shared_preferences` |

## Getting started

```bash
flutter pub get
flutter run
```

## Navigation flow

```
launch
  └─ redirect guard
       ├─ onboarding not done  →  /onboarding
       ├─ not purchased        →  /paywall
       └─ both done            →  /home
```

Flags are persisted in `SharedPreferences`, so the redirect lands the user directly on `/home` on subsequent launches.

## Project structure

```
lib/
├── main.dart
├── core/
│   ├── app.dart
│   ├── router.dart
│   ├── di.dart
│   ├── theme/
│   ├── constants/
│   └── utils/
└── features/
    ├── onboarding/
    ├── paywall/
    └── home/
```

See [CLAUDE.md](CLAUDE.md) for the full architecture reference.

## Useful commands

```bash
flutter analyze       # static analysis
flutter test          # run tests
dart format lib/      # format code
```
