import '../../domain/entities/app_settings.dart';

/// Contract for the Settings feature's data source (ETS-10).
///
///   UI → Controller → SettingsRepository → SettingsDatasource → storage
///
/// Wiring rules (frozen): a repository may depend on this datasource;
/// nothing above the repository layer may touch it, and the datasource
/// must never expose Hive internals — concrete implementations wrap
/// storage and throw `AppException` subtypes on failure (ETS-06 contract).
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. The datasource reads/writes a single row under
/// the singleton `primary` key in the `app_settings` box and performs no
/// business logic.
abstract interface class SettingsDatasource {
  /// Returns the persisted row, or null when nothing has been stored yet.
  Future<AppSettings?> getSettings();

  /// Persists (insert-or-replace) the whole settings row.
  Future<void> putSettings(AppSettings settings);
}
