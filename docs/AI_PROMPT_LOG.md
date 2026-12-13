# AI Prompt Log

The following are the project-related prompts from the implementation conversation. Command output and attached images are described where their contents are not available as text.

1. Add the optional `unreadOnly` parameter through repository and use case for `getAllNotices`.
2. Should `notice_board_mock_api_interceptor.dart` be moved to a separate service folder?
3. Do it.
4. Review the notice board notifier; I am trying to add Riverpod code generation. What should I do now?
5. I ran `dart run build_runner build --delete-conflicting-outputs`, but it wrote zero outputs; here is the output.
6. Should I remove `notice_board_provider.dart`?
7. Is it needed?
8. Why do we need this provider?
9. I don't want this provider file.
10. Follow my code pattern and complete the remaining work shown in the attached image, using `doc/doc.md`. Ask and wait if anything is unclear.
11. For now, do only the two POST endpoints.
12. Review the doc and tell me what work remains.
13. Do the checklist: correct the Bengali mock data; persist read status; add unread count; add pull-to-refresh; complete fetch loading/empty/error states; add fail-once debug switches for load/save and a separate five-second loading delay.
14. Complete the submission checklist: localization, README and AI prompt log, screenshots and a 30-second recording, formatting and `flutter analyze`. Also add a drawer for the existing theme and language controls.
15. Do not use `material_ui`.
16. Use the connected Samsung tablet for evidence capture.
17. Review the doc and tell me what remains and whether the implementation follows it.
18. Make the shimmer look like the attached reference image (loading, empty, and error states).
19. Make the empty state match the attached megaphone illustration design.
20. Extract `_buildEmptyState` into an `EmptyScreenWidget` in the widgets folder.
21. Use the existing theme code to give the empty-state surface a dark-mode color.
22. Use `CustomContainerComponent` and `CustomText` throughout the notice board views, and set `maxLines` on custom text.
23. Add an empty-state preview switch to the drawer so the video can show both the empty state and notice data.
24. Change selected chip text to white in light and dark themes.
25. Replace the drawer's red accent with a color from the assignment palette, extend the header color into the top status-bar area, add space under the language button, and allow more lines in the preview text.
26. Match the save-failure snackbar to the attached dark pill with an orange Retry action; extract it into a separate widget.
27. Add network-offline handling with the connectivity mixin and app-level connectivity builder, and open Wi-Fi settings from Retry.
28. Check whether the optional category, swipe/undo, and attachment-chip bonuses are done, then add the missing ones.
