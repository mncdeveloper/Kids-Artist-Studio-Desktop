import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/hive_box_names.dart';
import '../../../../core/exceptions/app_exception.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../models/drawing_models.dart';
import 'drawing_datasource.dart';

/// Hive-backed [DrawingDatasource] (Feature-03).
///
/// Owns the `drawing_strokes` and `drawing_drafts` boxes. Operations use the
/// `artworkId` as the key.
class HiveDrawingDatasource implements DrawingDatasource {
  const HiveDrawingDatasource({
    Box<dynamic>? strokesBox,
    Box<dynamic>? draftsBox,
    Box<dynamic>? preferencesBox,
  })  : _strokesBox = strokesBox,
        _draftsBox = draftsBox,
        _preferencesBox = preferencesBox;

  final Box<dynamic>? _strokesBox;
  final Box<dynamic>? _draftsBox;
  final Box<dynamic>? _preferencesBox;

  Future<Box<dynamic>> _openStrokesBox() async {
    if (_strokesBox != null) return _strokesBox!;
    if (Hive.isBoxOpen(HiveBoxNames.drawingStrokes)) {
      return Hive.box<dynamic>(HiveBoxNames.drawingStrokes);
    }
    return await Hive.openBox<dynamic>(HiveBoxNames.drawingStrokes);
  }

  Future<Box<dynamic>> _openDraftsBox() async {
    if (_draftsBox != null) return _draftsBox!;
    if (Hive.isBoxOpen(HiveBoxNames.drawingDrafts)) {
      return Hive.box<dynamic>(HiveBoxNames.drawingDrafts);
    }
    return await Hive.openBox<dynamic>(HiveBoxNames.drawingDrafts);
  }

  Future<Box<dynamic>> _openPreferencesBox() async {
    if (_preferencesBox != null) return _preferencesBox!;
    if (Hive.isBoxOpen(HiveBoxNames.drawingPreferences)) {
      return Hive.box<dynamic>(HiveBoxNames.drawingPreferences);
    }
    return await Hive.openBox<dynamic>(HiveBoxNames.drawingPreferences);
  }

  @override
  Future<String?> getPreference(String key) async {
    try {
      final box = await _openPreferencesBox();
      final value = box.get(key);
      return value is String ? value : null;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to read preference $key.',
        cause: error,
      );
    }
  }

  @override
  Future<void> putPreference(String key, String value) async {
    try {
      final box = await _openPreferencesBox();
      await box.put(key, value);
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to write preference $key.',
        cause: error,
      );
    }
  }

  @override
  Future<CanvasDrawing> getStrokes(String artworkId) async {
    try {
      final box = await _openStrokesBox();
      final stored = box.get(artworkId);

      if (stored is! CanvasDrawingModel) {
        throw CacheException('No strokes found for artworkId: $artworkId');
      }
      return stored.toEntity();
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to read strokes for $artworkId.',
        cause: error,
      );
    }
  }

  @override
  Future<void> putStrokes(CanvasDrawing canvas) async {
    try {
      final box = await _openStrokesBox();
      await box.put(
        canvas.artworkId,
        CanvasDrawingModel.fromEntity(canvas),
      );
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to write strokes for ${canvas.artworkId}.',
        cause: error,
      );
    }
  }

  @override
  Future<void> deleteStrokes(String artworkId) async {
    try {
      final box = await _openStrokesBox();
      if (!box.containsKey(artworkId)) {
        throw CacheException('No strokes to delete for artworkId: $artworkId');
      }
      await box.delete(artworkId);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to delete strokes for $artworkId.',
        cause: error,
      );
    }
  }

  @override
  Future<CanvasDrawing> getDraft(String artworkId) async {
    try {
      final box = await _openDraftsBox();
      final stored = box.get(artworkId);

      if (stored is! CanvasDrawingModel) {
        throw CacheException('No draft found for artworkId: $artworkId');
      }
      return stored.toEntity();
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to read draft for $artworkId.',
        cause: error,
      );
    }
  }

  @override
  Future<void> putDraft(CanvasDrawing draft) async {
    try {
      final box = await _openDraftsBox();
      await box.put(
        draft.artworkId,
        CanvasDrawingModel.fromEntity(draft),
      );
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to write draft for ${draft.artworkId}.',
        cause: error,
      );
    }
  }

  @override
  Future<void> deleteDraft(String artworkId) async {
    try {
      final box = await _openDraftsBox();
      if (!box.containsKey(artworkId)) {
        throw CacheException('No draft to delete for artworkId: $artworkId');
      }
      await box.delete(artworkId);
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to delete draft for $artworkId.',
        cause: error,
      );
    }
  }
}
