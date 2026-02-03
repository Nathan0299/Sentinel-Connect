# Sentinel Connect (root app)

This repo now uses the root Flutter app (`lib/`, `test/`, `pubspec.yaml`) as the canonical codebase.

## Status
- Primary app: root project (run from repo root).
- Legacy UI prototype: moved to `frontend-legacy/` for reference only; not built by default.

## Getting Started
```
flutter pub get
flutter run
```

## Tests
```
flutter test
```

## Notes
- Bluetooth support depends on `flutter_blue_plus`; ensure platform permissions are granted.
- QR features use `qr_flutter` and `qr_code_scanner`.
