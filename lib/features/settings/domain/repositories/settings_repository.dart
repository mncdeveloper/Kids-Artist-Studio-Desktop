import '../../../../app/localization/app_language.dart';
import '../../../../app/theme/theme_manager.dart';
import '../../../../core/errors/failure.dart';
import '../entities/app_settings.dart';

/// Contract for the Settings feature's data access (ETS-10).
///
///   UI → SettingsController → SettingsRepository → SettingsDatasource → storage
///
/// Wiring rules (frozen): a controller may depend on this repository; the
/// repository may depend on datasources and services — never the other way
/// around, and never on Hive/storage directly.
///
/// The method surface below is approved by the ETS-10 Repository
/// Architecture milestone. The Settings feature is the **sole writer** of
/// the `app_settings` box; app-level providers (`themeProvider`,
/// `AppLanguage`) will consume it once the Settings feature is wired.
abstract interface class SettingsRepository {
  /// Returns the persisted settings, or `AppSettings.defaults()` when
  /// nothing has been stored yet (never throws for "missing").
  ///
  /// Throws [StorageFailure] on unexpected infrastructure errors.
  Future<AppSettings> getSettings();

  /// Persists [AppSettings.themeMode]. Throws [StorageFailure] on
  /// unexpected infrastructure errors.
  Future<void> setThemeMode(AppThemeMode mode);

  /// Persists [AppSettings.language]. Throws [StorageFailure] on
  /// unexpected infrastructure errors.
  Future<void> setLocale(AppLanguage language);

  /// Persists [AppSettings.onboardingCompleted]. Throws [StorageFailure]
  /// on unexpected infrastructure errors.
  Future<void> setOnboardingCompleted(bool completed);

  /// Persists [AppSettings.soundEnabled]. Throws [StorageFailure] on
  /// unexpected infrastructure errors.
  Future<void> setSoundEnabled(bool enabled);

  /// Persists [AppSettings.hapticsEnabled]. Throws [StorageFailure] on
  /// unexpected infrastructure errors.
  Future<void> setHapticsEnabled(bool enabled);

  /// Updates the review-related state fields.
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  });

  /// Restores [AppSettings.defaults()], wiping any persisted preferences.
  ///
  /// Throws [StorageFailure] on unexpected infrastructure errors.
  Future<void> resetSettings();
}
