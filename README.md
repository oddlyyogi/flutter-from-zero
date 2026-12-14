# Flutter from Zero: flutter-from-zero

[![ci](https://github.com/oddlyyogi/flutter-from-zero/actions/workflows/ci.yml/badge.svg)](https://github.com/oddlyyogi/flutter-from-zero/actions/workflows/ci.yml)

The code for the **Flutter** video course. One app, **Streaks** (a habit tracker), grows chapter by chapter: from the
`flutter create` counter to Dart models, widgets and layouts, taps and forms, navigation with go_router, view models
with provider, saved data with shared_preferences and sqflite, a server with http, theming and animation, tests,
performance work and a release build.

Built with Flutter 3.50.3 and Dart 3.14.3. The root of this repository is the newest version of Streaks; each chapter's
finished project is in [`chapters/`](chapters).

| # | Chapter | Folder |
|---|---------|--------|
| 1 | Your First Flutter App Running | [chapters/01-your-first-flutter-app-running](chapters/01-your-first-flutter-app-running) |
| 2 | Dart You Need for Flutter | [chapters/02-dart-you-need-for-flutter](chapters/02-dart-you-need-for-flutter) |
| 3 | Build Screens From Widgets | [chapters/03-build-screens-from-widgets](chapters/03-build-screens-from-widgets) |
| 4 | Layouts That Don't Overflow | [chapters/04-layouts-that-dont-overflow](chapters/04-layouts-that-dont-overflow) |
| 5 | Make Taps Actually Do Something | [chapters/05-make-taps-actually-do-something](chapters/05-make-taps-actually-do-something) |
| 6 | Move Between Screens | [chapters/06-move-between-screens](chapters/06-move-between-screens) |
| 7 | Untangle State From Widgets | [chapters/07-untangle-state-from-widgets](chapters/07-untangle-state-from-widgets) |
| 8 | Keep Data After Restarts | [chapters/08-keep-data-after-restarts](chapters/08-keep-data-after-restarts) |
| 9 | Load Data From the Internet | [chapters/09-load-data-from-the-internet](chapters/09-load-data-from-the-internet) |
| 10 | Make It Look Polished | [chapters/10-make-it-look-polished](chapters/10-make-it-look-polished) |
| 11 | Catch Bugs Before Users Do | [chapters/11-catch-bugs-before-users-do](chapters/11-catch-bugs-before-users-do) |
| 12 | Fix Janky Scrolling | [chapters/12-fix-janky-scrolling](chapters/12-fix-janky-scrolling) |
| 13 | Build It for Release | [chapters/13-build-it-for-release](chapters/13-build-it-for-release) |

## Run it

```bash
flutter pub get
flutter run
```

Pick a device with `flutter devices` and `flutter run -d <device>`. iOS builds need Xcode on a Mac; Android and the web
work everywhere. Check the code the same way the CI does:

```bash
flutter analyze
flutter test
```

Each chapter folder is a complete Flutter project: `cd chapters/03-build-screens-from-widgets` and run the same commands.

## License

MIT
