# purchase_test

Flutter app with onboarding, paywall, and home screen.

## Stack

| Concern | Package |
|---|---|
| Navigation | `go_router` |
| State management | `flutter_bloc` |
| Dependency injection | `provider` |
| Persistence | `shared_preferences` |

## Как запустить

```bash
# Установить зависимости
flutter pub get

# Запустить (выбор устройства автоматически)
flutter run

# Запустить на конкретном устройстве
flutter devices              # посмотреть список
flutter run -d <device_id>

# Сборка
flutter build apk            # Android
flutter build ios            # iOS
flutter build macos          # macOS
```

## Архитектура

Приложение построено по feature-based структуре. Каждая фича (onboarding, paywall, home) изолирована и содержит свои слои: `bloc/`, `data/`, `pages/`, `widgets/`.

```
lib/
├── main.dart                    # Точка входа: инициализация SharedPreferences, DI, запуск App
├── core/
│   ├── app.dart                 # Корневой виджет, MaterialApp.router
│   ├── router.dart              # GoRouter с redirect-гвардами
│   ├── di.dart                  # MultiProvider: репозитории и роутер
│   ├── theme/                   # ThemeData, цвета
│   ├── constants/               # AppRoutes, AppPrefsKeys
│   └── utils/
│       └── shared_prefs_helper.dart  # Типизированная обёртка над SharedPreferences
└── features/
    ├── onboarding/
    ├── paywall/
    └── home/
```

**Ключевые принципы:**

- Репозитории и `GoRouter` — глобальные провайдеры через `MultiProvider` в `di.dart`.
- Блоки **не** в DI; каждая страница создаёт свой `BlocProvider` — время жизни блока ограничено экраном.
- `SharedPreferences` доступен только через `SharedPrefsHelper`, не напрямую.

### Навигационный поток

```
launch
  └─ redirect guard (router.dart)
       ├─ onboarding не пройден  →  /onboarding
       ├─ покупка не совершена   →  /paywall
       └─ всё выполнено          →  /home
```

Флаги хранятся в `SharedPreferences`, поэтому при повторном запуске пользователь сразу попадает на `/home`.

## Что можно улучшить

### RevenueCat
Текущая реализация `PaywallRepository` просто сохраняет флаг в `SharedPreferences` — реальных покупок нет. Следующий шаг — подключить [RevenueCat](https://www.revenuecat.com/):

- Заменить `paywall_repository.dart` на обёртку над `purchases_flutter`
- Использовать `Offerings` и `Package` из RevenueCat вместо хардкоженных продуктов
- Перенести логику restore purchases в SDK

### Локализация
Все строки сейчас захардкожены в виджетах. Для поддержки нескольких языков:

- Подключить `flutter_localizations` и `intl`
- Вынести строки в `.arb`-файлы (`lib/l10n/`)
- Использовать `AppLocalizations.of(context)` вместо строковых литералов

### Иконка приложения и сплэш-экран
Сейчас используются дефолтные иконка Flutter и нативный сплэш. Для продакшн-вида:

- Подключить [`flutter_launcher_icons`](https://pub.dev/packages/flutter_launcher_icons) — сгенерирует иконки для Android и iOS из одного исходного файла
- Подключить [`flutter_native_splash`](https://pub.dev/packages/flutter_native_splash) — заменит белый экран при старте на кастомный фон с логотипом
- Конфигурация обоих пакетов выносится в `pubspec.yaml` (`flutter_launcher_icons:` / `flutter_native_splash:`)
- Запуск генерации: `dart run flutter_launcher_icons` и `dart run flutter_native_splash:create`

### Тесты
Тестовое покрытие минимально. Приоритеты:

- **Unit-тесты блоков** — проверить состояния и переходы (`PaywallBloc`, `OnboardingBloc`)
- **Unit-тесты репозиториев** — мокировать `SharedPrefsHelper`, проверять чтение/запись флагов
- **Widget-тесты страниц** — проверить навигацию после событий блока
- **Integration-тест** — пройти весь флоу onboarding → paywall → home

## Полезные команды

```bash
flutter analyze       # статический анализ
flutter test          # запустить тесты
dart format lib/      # форматирование кода
```
