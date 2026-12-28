# College Alert — Campus Event Reminders

A beginner-friendly Flutter application for organizing campus events and receiving scheduled local reminders. The Flutter project lives in the `flutter_college_alert/` directory.

## Features

- Event listing with search and category UI
- Add campus events and schedule reminders
- Calendar and profile screens
- Local event storage using SharedPreferences
- Notification scheduling through timezone-aware local notifications

## Technology stack

Flutter · Dart · flutter_local_notifications · timezone · SharedPreferences

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](flutter_college_alert/pubspec.yaml) (Dart constraint: `>=2.17.0 <3.0.0`).
- A supported device/emulator and the required platform development tools.
- Test scheduled reminders on a device with notification permissions. Follow the existing [app README](flutter_college_alert/README.md) for additional setup notes.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/College_Alert_application.git
cd College_Alert_application/flutter_college_alert
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
```

## Code overview

- [`flutter_college_alert/lib/screens/`](flutter_college_alert/lib/screens/)
- [`flutter_college_alert/lib/services/notification_service.dart`](flutter_college_alert/lib/services/notification_service.dart)
- [`flutter_college_alert/lib/services/storage.dart`](flutter_college_alert/lib/services/storage.dart)
- [`flutter_college_alert/README.md`](flutter_college_alert/README.md)

## Project status

A local event-reminder demo; this is not a campus-wide push notification system.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
