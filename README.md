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

25. Add these UX requirements: unread notices must be distinguishable without relying on colour; tapping a notice expands it in place and marks it read immediately; the unread count updates immediately; a failed save restores the unread state and offers Retry in a friendly snackbar; support pull-to-refresh and skeleton loading; and show “You're all caught up” when the Unread filter is empty.
26. Set the expanded notice body limit to 50 lines.
27. Prepare the submission: use a Git repository with at least three meaningful commits, ensure `flutter analyze` is clean and the code is formatted, document how to run the app, key decisions, cut scope, and future work in the README, list AI prompts one by one, and provide screenshots of every screen on one phone plus a 30-second screen recording.

## Evidence

The current captures in [docs/evidence](docs/evidence) were made on the Samsung tablet: all notices, settings drawer, dark theme, English drawer, loading skeleton, and load error. The walkthrough file is 10.4 seconds. Captures for the expanded notice and the Unread “You're all caught up” empty state, plus a full 30-second recording, still need to be made on a connected device.
