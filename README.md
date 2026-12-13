# Notice 101

A Flutter notice board demo with bilingual sample notices, unread filters, inline notice expansion, and read-state updates.

## Run the app

Use the Flutter SDK selected in `.fvmrc` (Flutter 3.47.5), then run:

```bash
flutter pub get
dart run build_runner build
flutter run
```

## Features

- English and Bangla UI and notice content.
- All, Unread, Exams, and Classes filters with a live unread count.
- Inline notice expansion and optimistic single/all read updates with rollback and retry.
- Swipe notices to mark them read or unread, with an Undo action.
- Expanded notices show a tappable attachment chip when a mock notice has a link.
- Read-state persistence across restarts using `SharedPreferences`.
- Dio mock API backed by `assets/mock/notices.json`; no real server or API key is required.
- Pull-to-refresh, shimmer loading placeholders, retryable errors, and empty states.
- Drawer controls for light/dark theme and English/Bangla language.
- Drawer preview toggle to show the empty state from an empty mock API response and restore the notices afterward.

## Design and technical decisions

- Riverpod code generation wires the notifier, use case, repository, and data sources.
- The Dio interceptor implements the documented notice endpoints and keeps mock updates in memory for the current app session.
- The repository overlays locally saved read flags on mock responses so those flags remain correct after an app restart.
- Easy Localization loads UI strings from `assets/translations/en.json` and `assets/translations/bn.json`.
- Theme and language preferences are saved locally; the UI uses the app's shared theme colors and responsive sizing.

### Mock API debug controls

Before a request, set the corresponding static field in `NoticeBoardMockApiInterceptor` from the debugger or temporarily in code:

```dart
NoticeBoardMockApiInterceptor.debugFailNextLoad = true;
NoticeBoardMockApiInterceptor.debugFailNextSave = true;
NoticeBoardMockApiInterceptor.debugUseFiveSecondLoadDelay = true;
```

The fail-next flags reset after one matching request. The five-second delay is enabled by default; set `debugUseFiveSecondLoadDelay = false` to use the normal 500 ms delay. For a fresh run, the fail-once switches can be set with `--dart-define=NOTICE_FAIL_NEXT_LOAD=true` and `--dart-define=NOTICE_FAIL_NEXT_SAVE=true`. The load-delay default can be overridden with `--dart-define=NOTICE_LONG_LOADING=false`.

## Scope and future work

The mock API can be replaced with a real backend later. More time would go toward automated coverage for persistence, rollback, and refresh, plus accessibility and visual regression checks.

## AI usage log

The project conversation prompts that informed these changes are recorded in [docs/AI_PROMPT_LOG.md](docs/AI_PROMPT_LOG.md).

## Evidence

Device screenshots and the 30-second walkthrough recording are stored in [docs/evidence](docs/evidence). They are captured on the connected Samsung tablet at the user's direction.
