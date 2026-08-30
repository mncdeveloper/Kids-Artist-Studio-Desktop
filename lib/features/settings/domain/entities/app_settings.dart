import 'package:equatable/equatable.dart';

import '../../../../app/localization/app_language.dart';
import '../../../../app/theme/theme_manager.dart';

/// The user's persisted app preferences (ETS-10 contract).
///
/// Owned by the Settings feature and stored as a single row under the
/// singleton `primary` key in the `app_settings` box. This is the data the
/// Settings feature reads/writes; the app-level `themeProvider` /
/// `AppLanguage` will consume it once Settings is wired (ETS-07 deferred
/// locale persistence lands here).
class AppSettings extends Equatable {
  const AppSettings({
    required this.themeMode,
    required this.language,
    required this.onboardingCompleted,
    required this.soundEnabled,
    required this.hapticsEnabled,
    this.lastReviewPromptDate,
    this.lastNotNowDate,
    this.meaningfulInteractionCount = 0,
    this.totalUsageTimeSeconds = 0,
  });

  /// Factory for the defaults used when nothing has been persisted yet.
  factory AppSettings.defaults() => const AppSettings(
        themeMode: AppThemeMode.light,
        language: AppLanguage.system,
        onboardingCompleted: false,
        soundEnabled: true,
        hapticsEnabled: true,
        meaningfulInteractionCount: 0,
        totalUsageTimeSeconds: 0,
      );

  /// Currently selected theme mode.
  final AppThemeMode themeMode;

  /// Currently selected language.
  final AppLanguage language;

  /// Whether the onboarding tour has been shown/completed.
  final bool onboardingCompleted;

  /// Whether in-app sound effects are enabled.
  final bool soundEnabled;

  /// Whether haptic feedback is enabled.
  final bool hapticsEnabled;

  /// Last time the review prompt was shown.
  final DateTime? lastReviewPromptDate;

  /// Last time the user tapped "Not Now".
  final DateTime? lastNotNowDate;

  /// Number of meaningful interactions (saves).
  final int meaningfulInteractionCount;

  /// Total time spent in the app in seconds.
  final int totalUsageTimeSeconds;

  /// A copy of these settings with [themeMode] replaced.
  AppSettings copyWithThemeMode(AppThemeMode mode) => AppSettings(
      themeMode: mode,
      language: language,
      onboardingCompleted: onboardingCompleted,
      soundEnabled: soundEnabled,
      hapticsEnabled: hapticsEnabled,
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds);

  /// A copy of these settings with [language] replaced.
  AppSettings copyWithLanguage(AppLanguage language) => AppSettings(
      themeMode: themeMode,
      language: language,
      onboardingCompleted: onboardingCompleted,
      soundEnabled: soundEnabled,
      hapticsEnabled: hapticsEnabled,
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds);

  /// A copy of these settings with [onboardingCompleted] replaced.
  AppSettings copyWithOnboardingCompleted(bool completed) => AppSettings(
      themeMode: themeMode,
      language: language,
      onboardingCompleted: completed,
      soundEnabled: soundEnabled,
      hapticsEnabled: hapticsEnabled,
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds);

  /// A copy of these settings with [soundEnabled] replaced.
  AppSettings copyWithSoundEnabled(bool enabled) => AppSettings(
      themeMode: themeMode,
      language: language,
      onboardingCompleted: onboardingCompleted,
      soundEnabled: enabled,
      hapticsEnabled: hapticsEnabled,
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds);

  /// A copy of these settings with [hapticsEnabled] replaced.
  AppSettings copyWithHapticsEnabled(bool enabled) => AppSettings(
      themeMode: themeMode,
      language: language,
      onboardingCompleted: onboardingCompleted,
      soundEnabled: soundEnabled,
      hapticsEnabled: enabled,
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds);

  AppSettings copyWithReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
    bool clearLastReviewPromptDate = false,
    bool clearLastNotNowDate = false,
  }) =>
      AppSettings(
        themeMode: themeMode,
        language: language,
        onboardingCompleted: onboardingCompleted,
        soundEnabled: soundEnabled,
        hapticsEnabled: hapticsEnabled,
        lastReviewPromptDate: clearLastReviewPromptDate ? null : (lastReviewPromptDate ?? this.lastReviewPromptDate),
        lastNotNowDate: clearLastNotNowDate ? null : (lastNotNowDate ?? this.lastNotNowDate),
        meaningfulInteractionCount: meaningfulInteractionCount ?? this.meaningfulInteractionCount,
        totalUsageTimeSeconds: totalUsageTimeSeconds ?? this.totalUsageTimeSeconds,
      );

  @override
  List<Object?> get props => [
        themeMode,
        language,
        onboardingCompleted,
        soundEnabled,
        hapticsEnabled,
        lastReviewPromptDate,
        lastNotNowDate,
        meaningfulInteractionCount,
        totalUsageTimeSeconds,
      ];
}
