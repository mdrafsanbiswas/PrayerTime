# Prayer Time

Prayer Time is a single-page Flutter app that displays daily prayer timings
from the Aladhan API. The app is structured using a layered clean architecture
with `core`, `domain`, `data`, and `presentation` modules under `lib/src/`.

## Stack

- Riverpod for dependency injection and state
- go_router for navigation
- Dio + Retrofit for network access
- SharedPreferences for lightweight persistence
- Flutter localization for English, Bangla, and Arabic

## Source layout

```text
lib/src/
├── core/
├── data/
├── domain/
└── presentation/
```

## Code generation

After changing Riverpod annotations, Retrofit contracts, or localization files,
run:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
```
