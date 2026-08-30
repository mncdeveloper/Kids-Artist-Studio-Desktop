import 'dart:async';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/services/analytics_service.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/core/services/connectivity_service.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';

/// Fixed metadata returned by every [FakeAppInfoService].
const fakeAppInfo = AppInfo(
  appName: 'Kids Artist Studio',
  version: '1.0.1',
  buildNumber: '1',
  platformName: 'android',
);

/// Fake [AppInfoService] that always returns [fakeAppInfo].
///
/// Reusable across every test that needs an app-metadata service — the same
/// shape the real implementation will expose through
/// `ServiceProviders.appInfoService`.
class FakeAppInfoService implements AppInfoService {
  @override
  Future<AppInfo> getAppInfo() async => fakeAppInfo;
}

/// Fake [ConnectivityService] with an injectable, controllable state.
///
/// Starts online; [setOnline] updates [isOnline] and emits on
/// [connectivityChanges], mirroring the ETS-08 contract (current state is
/// not replayed on listen).
class FakeConnectivityService implements ConnectivityService {
  final _controller = StreamController<bool>.broadcast();

  bool _online = true;

  @override
  Future<bool> get isOnline async => _online;

  @override
  Stream<bool> get connectivityChanges => _controller.stream;

  void setOnline(bool value) {
    _online = value;
    _controller.add(value);
  }
}

/// Fake [AnalyticsService] that records every event for assertions.
class FakeAnalyticsService implements AnalyticsService {
  final List<AnalyticsEvent> recorded = [];

  @override
  Future<void> trackEvent(AnalyticsEvent event) async {
    recorded.add(event);
  }
}

/// Fake [SettingsRepository] that holds state in memory.
class FakeSettingsRepository implements SettingsRepository {
  AppSettings _settings = AppSettings.defaults();

  @override
  Future<AppSettings> getSettings() async => _settings;

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {
    _settings = _settings.copyWithThemeMode(mode);
  }

  @override
  Future<void> setLocale(AppLanguage language) async {
    _settings = _settings.copyWithLanguage(language);
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    _settings = _settings.copyWithOnboardingCompleted(completed);
  }

  @override
  Future<void> setSoundEnabled(bool enabled) async {
    _settings = _settings.copyWithSoundEnabled(enabled);
  }

  @override
  Future<void> setHapticsEnabled(bool enabled) async {
    _settings = _settings.copyWithHapticsEnabled(enabled);
  }

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {
    _settings = _settings.copyWithReviewState(
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds,
    );
  }

  @override
  Future<void> resetSettings() async {
    _settings = AppSettings.defaults();
  }
}
