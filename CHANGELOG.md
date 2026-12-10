## [2.0.0] - 09/12/2026

* **Breaking Changes**:
  * Requires Flutter 3.47.0 or newer and Dart 3.13.0 or newer.
  * Migrated from `package:flutter/material.dart` to the standalone [`material_ui`](https://pub.dev/packages/material_ui) package, following the [official migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). Apps must depend on `material_ui` (it is pulled in transitively).
* **Improvements**:
  * Verified with Flutter 3.50.1 (Dart 3.14.0).
  * Replaced deprecated `MaterialStateProperty` and `Color.red/green/blue/opacity` usages.
  * `flutter analyze` reports no issues with `flutter_lints`.
* **Tests**:
  * Added widget tests for `CollapsingToolbar` and unit tests for the color helpers.
* **Example**:
  * Migrated to `material_ui`.
  * Simplified the example app and aligned the bundle id to `com.romanticdeveloper.example` on Android and iOS.
  * Upgraded the Android project (Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20) to build with Flutter 3.50.1.
  * Stopped tracking `pubspec.lock` files.

## [1.0.0] - 11/08/2021

* First release version.
