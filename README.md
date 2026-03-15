# serenity

Prototype-first Flutter starter for Android and web using Riverpod and GoRouter.

## Antigravity Prompt Pack

1. `Scaffold an empty Flutter app in the current folder only. Use project name serenity, org dev.vincent, and platforms android,web. Do not create nested directories, extra platforms, backend code, codegen, persistence, or additional features. Report the exact files created.`
2. `Add only flutter_riverpod and go_router to pubspec.yaml. Do not add codegen, Firebase, persistence, or UI helper packages. Run flutter pub get and report the exact dependency diff.`
3. `Write a failing smoke test that expects ProviderScope(child: SerenityApp()) to render Serenity Home and Prototype starter ready. Then implement the minimum lib/main.dart, lib/app.dart, and home_screen.dart code to make it pass. Keep routing out of scope for this step.`
4. `Write a failing router smoke test for / -> /prototype -> /. Then add a minimal GoRouter setup with only / and /prototype, convert SerenityApp to MaterialApp.router, add the Prototype Screen with Back Home navigation, and rerun flutter analyze, flutter test, flutter build apk --debug, flutter build web, flutter devices, and one flutter run target by the documented rule.`

## Verification

Run these commands in order:

```bash
flutter analyze
flutter test
flutter build apk --debug
flutter build web
flutter devices
timeout 90s flutter run -d chrome --web-port 7357
```

If Chrome is unavailable, replace the last command with the Android device id returned by `flutter devices`:

```bash
timeout 90s flutter run -d <device-id>
```
