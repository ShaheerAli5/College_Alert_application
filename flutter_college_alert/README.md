# College Alert (Flutter)

Simple beginner-friendly Flutter app that notifies students about campus events.

Getting started

1. Install Flutter: https://flutter.dev/docs/get-started/install
2. From this project folder run:

```bash
flutter pub get
flutter run
```

Notes
- This project uses `flutter_local_notifications`, `timezone`, and `flutter_native_timezone` to schedule local notifications.
- On Android, ensure you have an emulator or device connected. For production you may want to add `RECEIVE_BOOT_COMPLETED` if you plan to reschedule notifications after reboot.
- The sample app includes two sample events; you can add events via the + button and schedule reminders.

Next steps I can do for you:
- Add AndroidManifest changes and sample icons.
- Improve persistence (save events to local storage).
- Add notification action buttons.
College Alert — Flutter

Overview:
- A beginner-friendly Flutter app to schedule campus event notifications.

Getting started:
1. Install Flutter and ensure `flutter` is on your PATH.
2. Open this folder in VS Code or Android Studio.
3. Run:

```bash
flutter pub get
flutter run
```

Notes:
- Uses `flutter_local_notifications` + `timezone` to schedule notifications at selected DateTimes.
- Events are stored using `shared_preferences` as a simple JSON list (beginner-friendly). For production, migrate to `sqflite` or `moor`/`drift`.
- Test by adding an event a few minutes into the future and keeping the device/emulator awake.

Next steps you might want:
- Add editing events and recurring events.
- Re-schedule notifications on device reboot.
- Improve UI and add icons.
