import 'package:hive_flutter/hive_flutter.dart';

import '../../features/drawing/infrastructure/models/drawing_models.dart';
import '../../features/gallery/infrastructure/models/gallery_model.dart';
import '../../features/learn/infrastructure/models/lesson_progress_model.dart';
import '../../features/settings/infrastructure/models/app_settings_model.dart';
import '../constants/hive_box_names.dart';
import 'logger_service.dart';

/// Centralized Hive storage bootstrap (ETS-06).
///
/// Owns the app's storage lifecycle:
///   1. [initialize]       — `Hive.initFlutter()` + adapters + boxes (app entry)
///   2. [registerAdapters] — every `TypeAdapter` the app needs
///   3. [openBoxes]        — every app-level box that must be open at startup
///
/// [registerAdapters] and [openBoxes] are intentionally public and separate
/// from [initialize] so unit tests can drive them against a temp directory
/// (`Hive.init`, no platform plugin). [initialize] itself only runs in the
/// real app.
abstract final class HiveInitializer {
  const HiveInitializer._();

  /// App-level boxes opened at startup, in open order. Feature milestones
  /// append their eagerly-opened boxes here (or open them lazily inside
  /// their datasource) when their storage ships.
  static const List<String> _boxesToOpen = <String>[HiveBoxNames.appSettings];

  /// Full app initialization: initializes the Flutter storage backend,
  /// registers every adapter, opens the app-level boxes, and logs the result.
  static Future<void> initialize() async {
    await Hive.initFlutter();
    registerAdapters();
    await openBoxes();
    LoggerService.info('Hive initialized — app storage ready');
  }

  /// Registers every Hive [TypeAdapter] the app needs.
  ///
  /// Must run before any typed box is opened. Feature milestones add their
  /// adapter registrations here (single composition point). Feature-01
  /// registers the Settings row adapter so the `app_settings` box can
  /// serialize [AppSettingsModel] objects.
  static void registerAdapters() {
    Hive.registerAdapter(AppSettingsModelAdapter());
    Hive.registerAdapter(DrawingElementModelAdapter());
    Hive.registerAdapter(CanvasDrawingModelAdapter());
    Hive.registerAdapter(ColoringPageStateModelAdapter());
    Hive.registerAdapter(GalleryItemModelAdapter());
    Hive.registerAdapter(LessonProgressModelAdapter());
  }
  /// Opens every app-level box. Idempotent — opening an already-open box
  /// returns the existing instance.
  static Future<void> openBoxes() async {
    for (final name in _boxesToOpen) {
      try {
        await Hive.openBox<dynamic>(name);
      } catch (e) {
        // If box is corrupted, delete it and open fresh
        LoggerService.error('Failed to open box $name, clearing data', error: e);
        await Hive.deleteBoxFromDisk(name);
        await Hive.openBox<dynamic>(name);
      }
    }
  }
}
