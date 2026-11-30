# Profile Card App — Flutter

A polished, responsive single-screen profile card application built with Flutter.

## Features
- Profile avatar with initials
- Name, role and short introduction
- Three reusable contact rows: email, phone and location
- Centered card with maximum width and responsive narrow-screen layout
- Flutter Material 3 styling and reusable `ContactRow` widget

## Personalize the card
Open `lib/main.dart` and edit:
- `Akash N S` — display name
- `AN` — avatar initials
- `APP DEVELOPMENT INTERN` — role
- Email, phone and location values

The phone number is a placeholder; replace it with the number you want displayed before submitting.

## Run in Chrome or Microsoft Edge (Windows)

### Option A — Run the full Flutter app locally
1. Install Flutter SDK: https://docs.flutter.dev/get-started/install/windows
2. Install Android Studio or Visual Studio Code and the Flutter/Dart extensions (for editing).
3. Install Google Chrome or Microsoft Edge.
4. Extract this ZIP folder.
5. Open the extracted `profile_card_app` folder in VS Code.
6. Open Terminal → New Terminal.
7. Run:
   ```bash
   flutter doctor
   flutter config --enable-web
   flutter pub get
   flutter devices
   ```
8. If Chrome appears in the device list, run:
   ```bash
   flutter run -d chrome
   ```
   For Edge, if Flutter lists it as a device:
   ```bash
   flutter run -d edge
   ```
9. To build a deployable web version:
   ```bash
   flutter build web
   ```
   Output is created in `build/web`.

### Option B — Run without installing Flutter (DartPad)
1. Open https://dartpad.dev
2. Select **New** → **Flutter**.
3. Replace the starter code with the contents of `lib/main.dart`.
4. Press **Run**.
5. Use DartPad's share option to submit your share link.

DartPad is a browser-based Flutter runner. It is useful for the guide's required share link; the ZIP is the complete local Flutter project.

## Submission checklist
- App runs without errors
- Profile card is centered and width-constrained
- Avatar, name, role and three contact rows are visible
- `ContactRow` is a reusable widget
- Check layout at narrow phone width
- Capture a screenshot of the running app
- Submit the DartPad share link, screenshot and a one-sentence explanation of a widget through the internship dashboard

## What is a widget?
A widget is a building block of a Flutter app's user interface. Widgets describe what appears on the screen and how it is arranged.
