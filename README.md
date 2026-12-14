# Notice 101

A bilingual Flutter notice board app with English and Bangla notices, category filters, theme and language controls, and persistent read-state updates. It uses a local JSON-backed mock API, so the app can be run without a production server or API credentials.

> [!IMPORTANT]
> ## 📲 Download Notice 101
> **[⬇️ Download the Android APK](https://drive.google.com/uc?export=download&id=1-diTwbCug-fXBc0c7SxOTLX86ORmSUl7)**
>
> Download the APK and install it on your Android device.

## Architecture

The project uses a **feature-first Clean Architecture** structure. Notice board code is grouped by feature and separated into three layers:

| Layer | Responsibility | Main code |
| --- | --- | --- |
| Presentation | Screens, widgets, UI state and user actions | `presentation/views`, `presentation/riverpod` |
| Domain | Notice entities, repository contracts and use cases | `domain/entities`, `domain/repository`, `domain/use_case` |
| Data | Models, mapping, repository implementation, local/remote data sources and mock API | `data/model`, `data/repository`, `data/data_source`, `data/service` |

Riverpod providers wire the data sources, repository, use case and `NoticeBoardNotifier`. The notifier exposes asynchronous screen state and applies optimistic read updates with rollback on failure. A Dio interceptor serves `assets/mock/notices.json` as a mock API. `SharedPreferences` keeps read flags and app preferences on the device.

## Packages

### App dependencies

| Package | Use |
| --- | --- |
| `flutter_riverpod`, `riverpod_annotation` | State management and generated providers for dependency wiring |
| `dio` | HTTP client used by the remote data source and mock API interceptor |
| `easy_localization`, `flutter_localizations` | English and Bangla UI localization |
| `go_router` | App routing |
| `connectivity_plus`, `app_settings` | Connectivity status and opening system settings from the offline flow |
| `shared_preferences` | Persist notice read states, theme and language preferences |
| `freezed_annotation`, `json_annotation` | Immutable data model and JSON serialization annotations |
| `flutter_screenutil`, `gap` | Responsive sizing and layout spacing |
| `text_component` | Shared `CustomText` rendering |
| `shimmer` | Loading skeletons |
| `url_launcher` | Open notice attachment links outside the app |

### Development and generation

| Package | Use |
| --- | --- |
| `build_runner`, `riverpod_generator` | Generate Riverpod providers |
| `freezed`, `json_serializable` | Generate immutable model and JSON serialization code |
| `flutter_gen_runner` | Generate asset references |
| `flutter_lints` | Dart and Flutter lint rules |
| `flutter_test` | Flutter test SDK support |

Additional optional packages declared in `pubspec.yaml` are `animated_theme_switcher`, `cached_network_image`, `cupertino_icons`, `flutter_gen`, `flutter_svg`, and `pretty_dio_clean_logger`. The current notice board screens do not directly call these packages.

## Screenshots

Fresh captures from the app running on a Moto G85 phone. Select a screenshot to open the full-size image.

### Notice list and filter buttons

| All notices | Unread | Exams | Classes |
| --- | --- | --- | --- |
| <a href="docs/evidence/01-all-notices-english-light.png"><img src="docs/evidence/01-all-notices-english-light.png" alt="All notices, English, light theme" width="180"></a> | <a href="docs/evidence/06-filter-unread.png"><img src="docs/evidence/06-filter-unread.png" alt="Unread filter selected" width="180"></a> | <a href="docs/evidence/07-filter-exams.png"><img src="docs/evidence/07-filter-exams.png" alt="Exams filter selected" width="180"></a> | <a href="docs/evidence/08-filter-classes.png"><img src="docs/evidence/08-filter-classes.png" alt="Classes filter selected" width="180"></a> |

### Themes and languages

| English light | English dark | Bangla light | Bangla dark |
| --- | --- | --- | --- |
| <a href="docs/evidence/02-settings-english-light.png"><img src="docs/evidence/02-settings-english-light.png" alt="English settings in light theme" width="180"></a> | <a href="docs/evidence/03-settings-english-dark.png"><img src="docs/evidence/03-settings-english-dark.png" alt="English settings in dark theme" width="180"></a> | <a href="docs/evidence/05-settings-bangla-light.png"><img src="docs/evidence/05-settings-bangla-light.png" alt="Bangla settings in light theme" width="180"></a> | <a href="docs/evidence/04-settings-bangla-dark.png"><img src="docs/evidence/04-settings-bangla-dark.png" alt="Bangla settings in dark theme" width="180"></a> |

The notice list is also captured in [Bangla light mode](docs/evidence/09-notices-bangla-light.png) and [English dark mode](docs/evidence/13-notices-english-dark.png).

### Empty state

| Bangla light | Bangla dark | English dark |
| --- | --- | --- |
| <a href="docs/evidence/10-empty-state-bangla-light.png"><img src="docs/evidence/10-empty-state-bangla-light.png" alt="Bangla empty state in light theme" width="180"></a> | <a href="docs/evidence/11-empty-state-bangla-dark.png"><img src="docs/evidence/11-empty-state-bangla-dark.png" alt="Bangla empty state in dark theme" width="180"></a> | <a href="docs/evidence/12-empty-state-english-dark.png"><img src="docs/evidence/12-empty-state-english-dark.png" alt="English empty state in dark theme" width="180"></a> |

### Swipe actions, attachments and errors

| Offline light | Offline dark | Mark as unread |
| --- | --- | --- |
| <a href="docs/evidence/14-without-internet-light.png"><img src="docs/evidence/14-without-internet-light.png" alt="Offline error in light theme" width="180"></a> | <a href="docs/evidence/15-without-internet-dar.png"><img src="docs/evidence/15-without-internet-dar.png" alt="Offline error in dark theme" width="180"></a> | <a href="docs/evidence/16-optional-make-unread.png"><img src="docs/evidence/16-optional-make-unread.png" alt="Swipe action to mark a notice unread" width="180"></a> |

| Mark as unread snackbar | Mark as read | Expanded notice with attachment |
| --- | --- | --- |
| <a href="docs/evidence/17-optional-make-unread-snackbar.png"><img src="docs/evidence/17-optional-make-unread-snackbar.png" alt="Undo snackbar after marking a notice unread" width="180"></a> | <a href="docs/evidence/18-optional-make-read.png"><img src="docs/evidence/18-optional-make-read.png" alt="Swipe action to mark a notice read" width="180"></a> | <a href="docs/evidence/19-attach-link.png"><img src="docs/evidence/19-attach-link.png" alt="Expanded notice with an attachment link" width="180"></a> |

### Loading shimmer

| Shimmer in dark theme | Shimmer in light theme |
| --- | --- |
| <a href="docs/evidence/20-shammer-dark.png"><img src="docs/evidence/20-shammer-dark.png" alt="Shimmer loading state in dark theme" width="180"></a> | <a href="docs/evidence/21-shammer-light.png"><img src="docs/evidence/21-shammer-light.png" alt="Shimmer loading state in light theme" width="180"></a> |

### All notices in dark theme

| All notices (সব নোটিশ) | Unread (অপঠিত) | Exams (পরীক্ষা) | Classes (ক্লাস) |
| --- | --- | --- | --- |
| <a href="docs/evidence/22-all-dark.png"><img src="docs/evidence/22-all-dark.png" alt="All notices in dark theme — সব নোটিশ" width="180"></a> | <a href="docs/evidence/24-filter-unread-dark.png"><img src="docs/evidence/24-filter-unread-dark.png" alt="Unread filter in dark theme — অপঠিত" width="180"></a> | <a href="docs/evidence/25-filter-exam-dar.png"><img src="docs/evidence/25-filter-exam-dar.png" alt="Exams filter in dark theme — পরীক্ষা" width="180"></a> | <a href="docs/evidence/26-filter-class-dark.png"><img src="docs/evidence/26-filter-class-dark.png" alt="Classes filter in dark theme — ক্লাস" width="180"></a> |

### Exit confirmation

<a href="docs/evidence/23-exit.png"><img src="docs/evidence/23-exit.png" alt="Exit confirmation sheet" width="180"></a>

## Demo video

**[▶ Play the demo video on Google Drive](https://drive.google.com/file/d/1AyC7-k-IEJon7AGosF6_6k6Hc9VQ8ge9/view?usp=sharing)**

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

### What was cut

- A production backend and server-side notice synchronization; the app uses the supplied mock API.
- Push notifications and background unread updates.
- Full attachment preview inside the app; attachment links open externally.
- Automated integration, persistence, rollback, and refresh coverage.

### With more time

I would connect a production backend, add automated coverage for persistence, rollback, and refresh, and add accessibility and visual regression checks.

## AI usage log

The main prompts that shaped development and review are listed below in chronological order. Brief confirmations and follow-up messages are omitted; related provider questions are grouped into one entry. Prompts referring to screenshots, command output, or project documents used those materials as context.

### Implementation and architecture

1. Add the optional `unreadOnly` parameter through the repository and use case for `getAllNotices`.
2. Move `notice_board_mock_api_interceptor.dart` into a separate service folder.
3. Review the notice board notifier. I am trying to add Riverpod code generation. What should I do now?
4. I ran `dart run build_runner build --delete-conflicting-outputs`, but it wrote zero outputs. Here is the output.
5. Review the role of `notice_board_provider.dart`, explain whether it is needed, and remove the file if it is not required.
6. Follow my code pattern and complete the remaining work shown in the attached image, using `doc/doc.md`. Ask and wait if anything is unclear.
7. For now, do only the two POST endpoints.
8. Review the document and tell me what work remains.
9. Complete this checklist: correct the Bengali mock data; persist read status; add the unread count; add pull-to-refresh; complete loading, empty, and error states; and add fail-once debug switches for load/save plus a separate five-second loading delay.

### Interface and feature requests

10. Complete the submission checklist: localization, README and AI prompt log, screenshots and a 30-second recording, formatting, and `flutter analyze`. Also add a drawer for the existing theme and language controls.
11. Do not use `material_ui`.
12. Use the connected Samsung tablet for evidence capture.
13. Review the document and tell me what remains and whether the implementation follows it.
14. Make the shimmer match the attached reference for loading, empty, and error states.
15. Make the empty state match the attached megaphone illustration design.
16. Extract `_buildEmptyState` into an `EmptyScreenWidget` in the widgets folder.
17. Use the existing theme code to give the empty-state surface a dark-mode color.
18. Use `CustomContainerComponent` and `CustomText` throughout the notice board views, and set `maxLines` on custom text.
19. Add an empty-state preview switch to the drawer so the video can show both the empty state and notice data.
20. Change selected chip text to white in light and dark themes.
21. Replace the drawer's red accent with a color from the assignment palette, extend the header color into the top status-bar area, add space under the language button, and allow more lines in the preview text.
22. Match the save-failure snackbar to the attached dark pill with an orange Retry action; extract it into a separate widget.
23. Add network-offline handling with the connectivity mixin and app-level connectivity builder, and open Wi-Fi settings from Retry.
24. Check whether the optional category, swipe/undo, and attachment-chip bonuses are done, then add anything that is missing.

### Review and submission

25. Add these UX requirements: unread notices must be distinguishable without relying on colour; tapping a notice expands it in place and marks it read immediately; the unread count updates immediately; a failed save restores the unread state and offers Retry in a friendly snackbar; support pull-to-refresh and skeleton loading; and show â€œYou're all caught upâ€ when the Unread filter is empty.
26. Set the expanded notice body limit to 50 lines.
27. Prepare the submission: use a Git repository with at least three meaningful commits, ensure `flutter analyze` is clean and the code is formatted, document how to run the app, key decisions, cut scope, and future work in the README, list AI prompts one by one, and provide screenshots of every screen on one phone plus a 30-second screen recording.

## Evidence

The screenshots above were captured from the app running on a connected Moto G85 phone. The gallery includes notice filters, theme and language settings, English and Bangla lists, empty states, swipe/read actions, attachments, and offline error screens. Use the [demo video link](https://drive.google.com/file/d/1AyC7-k-IEJon7AGosF6_6k6Hc9VQ8ge9/view?usp=sharing) above to play the recording on Google Drive.






