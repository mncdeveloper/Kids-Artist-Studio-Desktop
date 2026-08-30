import 'dart:async';

import 'package:flutter/foundation.dart' show VoidCallback;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:in_app_review/in_app_review.dart';
import '../../../../app/localization/app_language.dart';
import '../../../../app/providers/repository_providers.dart';
import '../../../../app/providers/service_providers.dart';
import '../../../../app/theme/theme_manager.dart';
import '../../../../core/errors/failure.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/services/logger_service.dart';
import '../../../../shared/models/shared_models.dart';
import '../../application/state/settings_state.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

/// Analytics event names for Settings changes (Feature-01).
///
/// Fire-and-forget, recorded only after a change has been persisted.
abstract final class SettingsAnalyticsEvents {
  static const String themeModeChanged = 'settings_theme_mode_changed';
  static const String languageChanged = 'settings_language_changed';
  static const String soundChanged = 'settings_sound_changed';
  static const String hapticsChanged = 'settings_haptics_changed';
  static const String onboardingChanged = 'settings_onboarding_changed';
  static const String reviewPromptShown = 'settings_review_prompt_shown';
  static const String reviewAccepted = 'settings_review_accepted';
  static const String reviewNotNow = 'settings_review_not_now';
  static const String similarAppOpened = 'settings_similar_app_opened';
  static const String reset = 'settings_reset';
}

/// Constants for review eligibility thresholds (Release 1).
abstract final class ReviewThresholds {
  static const int minInteractions = 3;
  static const int minUsageSeconds = 300; // 5 minutes
}

/// Controller for the Settings feature (Feature-01).
///
/// Holds the applied [SettingsState] and is the single bridge between the
/// Settings screen and [SettingsRepository]. Every mutation:
///   1. optimistically applies the change so the UI updates instantly,
///   2. persists it through the repository (wrapped in `ViewState.guard`),
///   3. reverts to the previous value and surfaces the typed [Failure] when
///      the write fails,
///   4. records an analytics event (fire-and-forget) on success.
///
/// The app-level `themeProvider` watches this controller, so a theme-mode
/// change propagates to `MaterialApp.router` automatically.
class SettingsController extends Notifier<SettingsState> {
  bool _reviewTriggeredThisSession = false;

  @override
  SettingsState build() {
    return SettingsState.initial();
  }

  SettingsRepository get _repository =>
      ref.read(RepositoryProviders.settingsRepository);

  AnalyticsService get _analytics =>
      ref.read(ServiceProviders.analyticsService);

  /// Loads the persisted settings (used at app start and on retry).
  Future<void> load() async {
    // build() returns isLoading: true by default. We only set it manually
    // on retries or manual triggers.
    if (!state.isLoading) {
      state = state.copyWith(isLoading: true, error: null);
    }

    final result = await ViewState.guard<AppSettings>(
      () => _repository.getSettings(),
    );

    result.maybeWhen(
      data: (settings) =>
          state = SettingsState(settings: settings, isLoading: false),
      failure: (failure) => state = SettingsState(
        settings: AppSettings.defaults(),
        isLoading: false,
        error: failure,
      ),
      orElse: () {},
    );
  }

  Future<void> setThemeMode(AppThemeMode mode) =>
      _persist(
        apply: (settings) => settings.copyWithThemeMode(mode),
        persist: () => _repository.setThemeMode(mode),
        onSuccess: () {
          unawaited(_track(
            SettingsAnalyticsEvents.themeModeChanged,
            {'theme_mode': mode.name},
          ));
        },
      );

  Future<void> setLanguage(AppLanguage language) =>
      _persist(
        apply: (settings) => settings.copyWithLanguage(language),
        persist: () => _repository.setLocale(language),
        onSuccess: () {
          unawaited(_track(
            SettingsAnalyticsEvents.languageChanged,
            {'language': language.code},
          ));
        },
      );

  Future<void> setSoundEnabled(bool enabled) =>
      _persist(
        apply: (settings) => settings.copyWithSoundEnabled(enabled),
        persist: () => _repository.setSoundEnabled(enabled),
        onSuccess: () {
          unawaited(_track(
            SettingsAnalyticsEvents.soundChanged,
            {'sound_enabled': enabled},
          ));
        },
      );

  Future<void> setHapticsEnabled(bool enabled) =>
      _persist(
        apply: (settings) => settings.copyWithHapticsEnabled(enabled),
        persist: () => _repository.setHapticsEnabled(enabled),
        onSuccess: () {
          unawaited(_track(
            SettingsAnalyticsEvents.hapticsChanged,
            {'haptics_enabled': enabled},
          ));
        },
      );

  Future<void> setOnboardingCompleted(bool completed) =>
      _persist(
        apply: (settings) => settings.copyWithOnboardingCompleted(completed),
        persist: () => _repository.setOnboardingCompleted(completed),
        onSuccess: () {
          unawaited(_track(
            SettingsAnalyticsEvents.onboardingChanged,
            {'completed': completed},
          ));
        },
      );

  bool get isEligibleForReview {
    if (!_reviewTriggeredThisSession) return false;

    final s = state.settings;
    final now = DateTime.now();
    
    final thresholdReached = s.meaningfulInteractionCount >= ReviewThresholds.minInteractions || 
                             s.totalUsageTimeSeconds >= ReviewThresholds.minUsageSeconds;
    if (!thresholdReached) return false;

    if (s.lastNotNowDate != null) {
      final lastNotNow = s.lastNotNowDate!;
      if (lastNotNow.year == now.year && lastNotNow.month == now.month && lastNotNow.day == now.day) {
        return false;
      }
    }
    
    if (s.lastReviewPromptDate != null) {
      final lastPrompt = s.lastReviewPromptDate!;
       if (lastPrompt.year == now.year && lastPrompt.month == now.month && lastPrompt.day == now.day) {
        return false;
      }
    }

    return true;
  }

  Future<void> incrementInteractionCount() async {
    _reviewTriggeredThisSession = true;
    final current = state.settings.meaningfulInteractionCount;
    await _repository.updateReviewState(meaningfulInteractionCount: current + 1);
    state = state.copyWith(settings: state.settings.copyWithReviewState(meaningfulInteractionCount: current + 1));
  }

  Future<void> recordUsageTime(int seconds) async {
    final oldTime = state.settings.totalUsageTimeSeconds;
    final newTime = oldTime + seconds;
    
    if (oldTime < ReviewThresholds.minUsageSeconds && newTime >= ReviewThresholds.minUsageSeconds) {
       _reviewTriggeredThisSession = true;
    }

    await _repository.updateReviewState(totalUsageTimeSeconds: newTime);
    state = state.copyWith(settings: state.settings.copyWithReviewState(totalUsageTimeSeconds: newTime));
  }

  Future<void> recordReviewPromptShown() async {
    _reviewTriggeredThisSession = false; // Reset session trigger once shown
    final now = DateTime.now();
    await _repository.updateReviewState(lastReviewPromptDate: now);
    state = state.copyWith(settings: state.settings.copyWithReviewState(lastReviewPromptDate: now));
    unawaited(_track(SettingsAnalyticsEvents.reviewPromptShown, const {}));
  }

  Future<void> recordNotNow() async {
    _reviewTriggeredThisSession = false; // Reset session trigger
    final now = DateTime.now();
    await _repository.updateReviewState(lastNotNowDate: now);
    state = state.copyWith(settings: state.settings.copyWithReviewState(lastNotNowDate: now));
    unawaited(_track(SettingsAnalyticsEvents.reviewNotNow, const {}));
  }

  Future<void> requestReview() async {
    final inAppReview = InAppReview.instance;
    try {
      if (await inAppReview.isAvailable()) {
        await inAppReview.requestReview();
        unawaited(_track(SettingsAnalyticsEvents.reviewAccepted, {'mechanism': 'in_app'}));
      } else {
        // Fallback to store listing if in-app review is not available
        await inAppReview.openStoreListing(appStoreId: 'com.mncdev.kidsartiststudio');
        unawaited(_track(SettingsAnalyticsEvents.reviewAccepted, {'mechanism': 'store_listing'}));
      }
    } catch (e) {
      LoggerService.error('Failed to request review', error: e);
    }
  }

  /// Restores [AppSettings.defaults()] and persists them.
  Future<void> resetSettings() async {
    final result = await ViewState.guard<void>(() => _repository.resetSettings());
    result.maybeWhen(
      data: (_) {
        state = SettingsState(settings: AppSettings.defaults());
        unawaited(_track(SettingsAnalyticsEvents.reset, const {}));
      },
      failure: (failure) => state = SettingsState(
        settings: state.settings,
        error: failure,
      ),
      orElse: () {},
    );
  }

  /// Shared mutation flow for the single-field setters.
  Future<void> _persist({
    required AppSettings Function(AppSettings) apply,
    required Future<void> Function() persist,
    required VoidCallback onSuccess,
  }) async {
    final previous = state.settings;
    state = SettingsState(settings: apply(previous));

    final result = await ViewState.guard<void>(persist);
    if (result is ViewFailure<void>) {
      state = SettingsState(settings: previous, error: result.failure);
      return;
    }
    onSuccess();
  }

  /// Records [event] fire-and-forget. A failing analytics provider must
  /// never crash the calling feature (ETS-11 contract), so all errors are
  /// swallowed here.
  Future<void> _track(String name, Map<String, Object> properties) async {
    try {
      await _analytics.trackEvent(
        AnalyticsEvent(name: name, properties: properties),
      );
    } on Object {
      // Intentionally ignored — analytics is best-effort.
    }
  }
}

final settingsControllerProvider =
    NotifierProvider<SettingsController, SettingsState>(
  SettingsController.new,
);
