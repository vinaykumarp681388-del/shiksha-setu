# AGENTS.md — Shiksha Setu (ಶಿಕ್ಷಾ ಸೇತು)

Permanent architecture and design rules for this repository.

## App Overview
- **App:** Shiksha Setu (ಶಿಕ್ಷಾ ಸೇತು) — offline, Kannada-first (with instant English switch) learning app for rural government primary schools.

## Architecture Layers
- **Layer 1 (Presentation):** `lib/screens/` with one file per screen (`profile_screen.dart`, `home_screen.dart`, `subject_screen.dart`, `learn_screen.dart`, `quiz_screen.dart`, `memory_match_screen.dart`, `drag_match_screen.dart`, `result_screen.dart`, `teacher_dashboard_screen.dart`) plus shared widgets in `lib/widgets.dart`.
- **Layer 2 (Application State):** `lib/app_state.dart` using `ChangeNotifier` exposed via `InheritedNotifier` (`AppScope`). No Riverpod, BLoC, Firebase, or internet backend.
- **Layer 3 (Content & Localization):** `lib/content.dart` and `lib/strings.dart`.
- **Layer 4 (Local Storage):** `shared_preferences` storing JSON locally.

## UI Rules
- Clean Material 3 child-friendly UI with large touch targets, rounded cards, emoji visuals, high contrast, and responsive layouts that never overflow on Android or Windows.
