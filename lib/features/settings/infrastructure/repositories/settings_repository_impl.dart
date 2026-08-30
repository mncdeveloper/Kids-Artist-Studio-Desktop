import '../../../../app/localization/app_language.dart';
import '../../../../app/theme/theme_manager.dart';
import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/services/logger_service.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_datasource.dart';

/// Concrete [SettingsRepository] backed by [SettingsDatasource] (Feature-01).
///
/// Settings is the sole writer of the `app_settings` box: every `set*`
/// method reads the current row, applies one field change via the domain
/// entity's `copyWith*` helpers, and persists the whole row again
/// (insert-or-replace).
///
/// Error contract (ETS-06): every repository method catches all
/// infrastructure exceptions and delegates to [FailureMapper.toFailure] —
/// the single `AppException -> Failure` boundary — so raw exceptions never
/// cross into the application layer.
class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl({required SettingsDatasource datasource})
      : _datasource = datasource;

  final SettingsDatasource _datasource;

  Future<AppSettings> _currentOrDefaults() async {
    final stored = await _datasource.getSettings();
    return stored ?? AppSettings.defaults();
  }

  @override
  Future<AppSettings> getSettings() async {
    try {
      final settings = await _currentOrDefaults();
      return settings;
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(current.copyWithThemeMode(mode));
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setLocale(AppLanguage language) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(current.copyWithLanguage(language));
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(
        current.copyWithOnboardingCompleted(completed),
      );
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setSoundEnabled(bool enabled) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(current.copyWithSoundEnabled(enabled));
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> setHapticsEnabled(bool enabled) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(current.copyWithHapticsEnabled(enabled));
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {
    try {
      final current = await _currentOrDefaults();
      await _datasource.putSettings(current.copyWithReviewState(
        lastReviewPromptDate: lastReviewPromptDate,
        lastNotNowDate: lastNotNowDate,
        meaningfulInteractionCount: meaningfulInteractionCount,
        totalUsageTimeSeconds: totalUsageTimeSeconds,
      ));
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }

  @override
  Future<void> resetSettings() async {
    try {
      await _datasource.putSettings(AppSettings.defaults());
    } on Object catch (error) {
      throw FailureMapper.toFailure(error);
    }
  }
}
