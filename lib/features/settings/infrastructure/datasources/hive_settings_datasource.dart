import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/hive_box_names.dart';
import '../../../../core/constants/storage_keys.dart';
import '../../../../core/exceptions/app_exception.dart';
import '../../../../core/services/logger_service.dart';
import '../../domain/entities/app_settings.dart';
import '../models/app_settings_model.dart';
import 'settings_datasource.dart';

/// Hive-backed [SettingsDatasource] (Feature-01).
///
/// Reads/writes the single settings row under `StorageKeys.primary` in the
/// `app_settings` box, stored as an [AppSettingsModel]. The box is opened
/// eagerly at boot by `HiveInitializer.openBoxes()`; this datasource only
/// looks it up on each operation, so constructing it never touches storage.
///
/// Contract compliance (ETS-06): throws [AppException] subtypes on
/// infrastructure failure ([DataSourceException]) and never leaks Hive
/// internals upward. `getSettings` returns `null` when nothing has been
/// stored yet (Settings is the "defaults when missing" case — no
/// [CacheException]).
class HiveSettingsDatasource implements SettingsDatasource {
  const HiveSettingsDatasource();

  Future<Box<dynamic>> _openBox() async {
    if (Hive.isBoxOpen(HiveBoxNames.appSettings)) {
      return Hive.box<dynamic>(HiveBoxNames.appSettings);
    }
    return await Hive.openBox<dynamic>(HiveBoxNames.appSettings);
  }

  @override
  Future<AppSettings?> getSettings() async {
    try {
      final box = await _openBox();
      final stored = box.get(StorageKeys.primary);

      if (stored is! AppSettingsModel) {
        LoggerService.info('HiveSettingsDatasource.getSettings() stored is not AppSettingsModel, returning null');
        return null;
      }
      final entity = stored.toEntity();
      LoggerService.info('HiveSettingsDatasource.getSettings() returning entity: $entity');
      return entity;
    } on AppException {
      LoggerService.error('HiveSettingsDatasource.getSettings() AppException rethrowing');
      rethrow;
    } on Object catch (error) {
      LoggerService.error('HiveSettingsDatasource.getSettings() unknown error', error: error);
      throw DataSourceException(
        'Failed to read settings from the app_settings box.',
        cause: error,
      );
    }
  }

  @override
  Future<void> putSettings(AppSettings settings) async {
    try {
      final box = await _openBox();
      await box.put(StorageKeys.primary, AppSettingsModel.fromEntity(settings));
    } on AppException {
      rethrow;
    } on Object catch (error) {
      throw DataSourceException(
        'Failed to write settings to the app_settings box.',
        cause: error,
      );
    }
  }
}
