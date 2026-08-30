# Phase 1 — Windows Functional Compatibility

This phase focuses on core platform compatibility for the Windows desktop version, specifically handling file saving, store links, and platform identification without modifying Android behavior.

## User Review Required

- **New Dependency**: `file_selector` will be added to support the Windows "Save As" dialog. This is the official Flutter package for file selection and saving.
- **Store Placeholder**: On Windows, the "Rate Us" and "More Apps" features will be directed to placeholders as the Microsoft Store URLs are not yet available.

## Proposed Changes

### Core Services

#### [MODIFY] [static_app_info_service.dart](file:///D:/Play+Console/Kids+Artist+Studio+Desktop/lib/core/services/static_app_info_service.dart)
- Update `_getPlatformName` to ensure Windows is correctly returned when running on desktop.

#### [MODIFY] [export_service.dart](file:///D:/Play+Console/Kids+Artist+Studio+Desktop/lib/core/services/export_service.dart)
- Integrate `file_selector` for Windows.
- Implement conditional logic:
    - **Android**: Continue using `gal` for gallery saving.
    - **Windows**: Use `getSavePath` to allow users to choose a destination and filename, then write bytes directly to disk.

### Features & UI Components

#### [MODIFY] [rate_us_dialog.dart](file:///D:/Play+Console/Kids+Artist+Studio+Desktop/lib/features/settings/presentation/widgets/rate_us_dialog.dart)
- Add platform branching.
- **Android**: Maintain existing `in_app_review` and Google Play links.
- **Windows**: Disable native review (not supported by `in_app_review` for Windows) and provide a placeholder for the Microsoft Store URL.

### Configuration

#### [MODIFY] [pubspec.yaml](file:///D:/Play+Console/Kids+Artist+Studio+Desktop/pubspec.yaml)
- Add `file_selector: ^1.0.3` (or latest stable compatible with project SDK).

---

## Verification Plan

### Automated Tests
- Run `flutter analyze` to ensure no linting or type errors.
- Run `flutter test` to ensure existing unit tests pass.
- Run `flutter build windows` to verify compilation.

### Manual Verification (to be performed by User)
- Verify that clicking "Save" on Windows opens a system file dialog.
- Verify that "Save" on Android still saves to the gallery.
- Verify that "Rate Us" in Settings does not crash on Windows.
