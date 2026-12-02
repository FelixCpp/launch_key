# Summon

**Summon** is a lightweight macOS menu-bar app that binds any application to a global keyboard shortcut. Press the combination from anywhere and the app launches or comes to the front — no Dock, no Spotlight, no mouse.

Built with Flutter and a thin native Swift layer, Summon lives quietly in the menu bar and listens for your shortcuts system-wide.

<p align="center">
  <img src="assets/Screenshot_Dashboard.png" alt="Summon dashboard showing the list of active shortcuts" width="32%">
  <img src="assets/Screenshot_App_Library.png" alt="Choosing an application from the app library" width="32%">
  <img src="assets/Screenshot_Key_Recording.png" alt="Recording a new keyboard shortcut" width="32%">
</p>

## Features

- **Global hotkeys** – Shortcuts work in every app, registered through Carbon's `RegisterEventHotKey`. No Accessibility permission is required and it works inside the App Sandbox.
- **Menu-bar only** – Runs as an agent app (`LSUIElement`), so there is no Dock icon and no main window, just a panel from the menu bar.
- **App library** – Lists every installed application with its real icon. You can search it, or pick any `.app` bundle from disk.
- **Shortcut recording** – Press the key combination you want and Summon records it. Combinations of ⌃ ⌥ ⇧ ⌘ plus a letter are supported.
- **Conflict detection** – Summon rejects combinations that are already taken by another app or by an existing Summon shortcut.
- **Shortcut validation** – Summon notices when a linked app is missing or has moved, and updates the path.
- **Pause / resume** – Mute all shortcuts with one click. The hotkeys stay reserved but do nothing until you resume.
- **Persistent storage** – Shortcuts are stored locally in a SQLite database (via [drift](https://pub.dev/packages/drift)).

## Screenshots

### Dashboard

All active shortcuts at a glance. The header shows how many shortcuts are active and whether Summon is listening. The power button pauses Summon.

<img src="assets/Screenshot_Dashboard.png" alt="Dashboard" width="420">

### Add an app – Step 1: pick the application

Browse installed applications, search by name, or open a `.app` bundle from any folder.

<img src="assets/Screenshot_App_Library.png" alt="App library" width="420">

### Add an app – Step 2: record the shortcut

Press the combination you want to use. Active modifiers are highlighted. Record again or save the shortcut.

<img src="assets/Screenshot_Key_Recording.png" alt="Shortcut recording" width="420">

## Requirements

| | |
|---|---|
| macOS | 12.0 (Monterey) or newer |
| Flutter | A version that ships **Dart ≥ 3.14** (the code uses primary constructors) |
| Xcode | Current Xcode with command-line tools |

## Getting started

```bash
git clone <repository-url>
cd summon/packages/summon_app

flutter pub get
flutter run -d macos
```

Build a release version:

```bash
flutter build macos --release
# → build/macos/Build/Products/Release/summon.app
```

## Code generation

The repository includes the generated files. Regenerate them after you change models, database tables or platform APIs.

**Dart code generation** (freezed, drift):

```bash
dart run build_runner build --delete-conflicting-outputs
```

**Platform channels** (pigeon):

```bash
for f in pigeons/*.dart; do dart run pigeon --input "$f"; done
```

## License

Summon is released under the [MIT License](LICENSE).
