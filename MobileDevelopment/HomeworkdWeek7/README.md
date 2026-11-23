# Week 7

Flutter exercises, one file per exercise in `lib/`.

```bash
flutter run -d chrome
```

`lib/main.dart` is the only entry point. Change the `home:` line to the screen you want, save, and hot-reload (`r`) to preview it — no home screen.

- `lib/ex_1.dart` — Exercise 1, custom buttons (`Ex1Screen`)
- `lib/ex_2_step_1_start.dart` — Exercise 2, favorite cards (`Ex2Screen`)
- `lib/ex_3_start.dart` — Exercise 3, image viewer (`Ex3Screen`)

Each exercise is a widget with its own `Scaffold`, so you drop it into `home:` in `main.dart` to test it alone.

Web (`-d chrome`) and desktop (`linux/`, needs `cmake` + `ninja-build` + `libgtk-3-dev`) targets are configured. Tests: `flutter test`.

Images live in `assets/` and are declared in `pubspec.yaml`.
