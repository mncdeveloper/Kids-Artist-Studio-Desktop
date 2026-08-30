import '../../../../core/errors/failure.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../domain/entities/canvas_drawing.dart';
import '../../domain/repositories/drawing_repository.dart';
import '../datasources/drawing_datasource.dart';

/// Concrete [DrawingRepository] (Feature-03).
///
/// Coordinates stroke and draft persistence through [DrawingDatasource].
/// Maps all infrastructure exceptions to [Failure] variants (ETS-10).
class DrawingRepositoryImpl implements DrawingRepository {
  const DrawingRepositoryImpl({required DrawingDatasource datasource})
      : _datasource = datasource;

  final DrawingDatasource _datasource;

  @override
  Future<void> saveStrokes(CanvasDrawing canvas) async {
    try {
      await _datasource.putStrokes(canvas);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<CanvasDrawing> loadStrokes(String artworkId) async {
    try {
      return await _datasource.getStrokes(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> saveDraft(CanvasDrawing draft) async {
    try {
      await _datasource.putDraft(draft);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<CanvasDrawing> loadDraft(String artworkId) async {
    try {
      return await _datasource.getDraft(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> deleteDraft(String artworkId) async {
    try {
      await _datasource.deleteDraft(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> deleteStrokes(String artworkId) async {
    try {
      await _datasource.deleteStrokes(artworkId);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<String?> getPreference(String key) async {
    try {
      return await _datasource.getPreference(key);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> putPreference(String key, String value) async {
    try {
      await _datasource.putPreference(key, value);
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}
