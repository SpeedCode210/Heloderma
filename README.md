# heloderma

A new Flutter project.

## Medication suggestions

The treatment form uses the backend's `/medication-suggestions/get` endpoint.
For local development, start the backend on port `5010`; the Android emulator
uses `http://10.0.2.2:5010` by default. Override the base URL for other devices
or a deployed server:

```shell
flutter run --dart-define=HELODERMA_BACKEND_URL=https://your-backend.example
```

Medication suggestions are optional, so names can still be entered manually
when the backend is unavailable.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
