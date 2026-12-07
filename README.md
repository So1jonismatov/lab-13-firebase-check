# firebase_check (Lab 13, Part 6)

A small Flutter app connected to my own Firebase project **lab13** (`lab13-cc732`).

- `flutterfire configure --project=lab13-cc732 --platforms=web,android` registered two apps (Project settings → Your apps):
  - `firebase_check (web)`, `1:348436146756:web:06683c6b255ea3cd4aaa11`
  - `firebase_check (android)`, `1:348436146756:android:6da2304e73dcbea24aaa11`
- It generated `lib/firebase_options.dart` (never edited by hand, run `flutterfire configure` again after adding a platform).
- `main()` calls `WidgetsFlutterBinding.ensureInitialized()` and then `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` before `runApp`.

Run: `flutter run -d edge` (or `flutter build web`). This laptop is Windows on ARM with no Android emulator, so it was checked on the web build.

Note: with Flutter 3.50 the newer `firebase_core_web` no longer brings in `flutter_web_plugins`, but the generated web plugin registrant still imports it, so `flutter build web` failed with `Couldn't resolve the package 'flutter_web_plugins'`. Adding `flutter_web_plugins: sdk: flutter` to `pubspec.yaml` fixed it.

## Screenshots (`screenshots/`)

- `app_running_web.png`: the app after `Firebase.initializeApp`, showing "Firebase connected" and the project id.
- `firebase_console_your_apps.jpg`: Firebase console, Project lab13 → Project settings → Your apps (android + web apps), signed in with my own account (shown in the account tooltip).
