# Mega Design Studio

A cross-platform Flutter design toolkit for Android and iOS. The project starts with a working set of design utilities and a modular registry designed to grow toward 10,000 genuinely useful tools.

## Status

This is the initial foundation, not a finished 10,000-tool product. The first release focuses on a usable design-tools shell and core utility implementations. Tools are registered as typed definitions with stable IDs, categories, input hints, and executable handlers. New tools should be added as tested modules rather than placeholder cards.

## Stack

- Flutter / Dart
- Material 3, light minimal theme
- No mandatory third-party runtime dependencies

## Run

Install Flutter (stable), then:

```bash
flutter pub get
flutter run
```

Build Android APK:

```bash
flutter build apk --release
```

Build iOS (requires macOS and Xcode):

```bash
flutter build ios --release
```

## Included working tools

- Color HEX inspector
- Color palette generator
- Contrast ratio checker
- Gradient CSS generator
- PX to REM converter
- Aspect ratio calculator
- Typography scale generator
- Spacing scale generator
- Border radius token generator
- Box shadow CSS generator

## Architecture

`lib/core/tool_definition.dart` defines the typed tool contract. `lib/data/tool_registry.dart` contains the discoverable catalog and executable handlers. The UI searches and filters definitions and renders a shared input/output screen. Keep IDs stable, add categories deliberately, and add tests for each handler. The 10,000-tool target is a capacity goal: populate it with distinct, useful, tested operations over staged releases, not duplicated labels.

## Quality gates

Before release, run `dart format .`, `flutter analyze`, and `flutter test`. Add unit tests for every new tool handler and integration tests for critical workflows.

## Privacy

The initial utilities run locally and do not upload user input. Do not add analytics, cloud sync, or AI services without documenting data flows and obtaining appropriate consent.