import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/app/providers/theme_provider.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/features/settings/application/state/settings_state.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/presentation/controllers/settings_controller.dart';
import '../../support/support.dart';

/// Feature-01 — Settings controller tests.
///
/// Drives [SettingsController] through a fake repository inside the ETS-12
/// [createTestContainer]. Proves: initial state, load-from-repository, the
/// optimistic apply / revert-on-failure mutation flow, reset-to-defaults,
/// analytics events (only on success), and the app-level `themeProvider`
/// consuming the controller. The final group pumps a real widget tree to
/// verify the theme change flows controller → provider → UI.
class _FakeSettingsRepository implements SettingsRepository {
  AppSettings settings = AppSettings.defaults();

  /// When true, the next single-field `set*` throws a [StorageFailure].
  bool failNextWrite = false;

  int resetCalls = 0;

  @override
  Future<AppSettings> getSettings() async => settings;

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {
    if (failNextWrite) {
      failNextWrite = false;
      throw const StorageFailure(message: 'write failed');
    }
    settings = settings.copyWithThemeMode(mode);
  }

  @override
  Future<void> setLocale(AppLanguage language) async {
    settings = settings.copyWithLanguage(language);
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    settings = settings.copyWithOnboardingCompleted(completed);
  }

  @override
  Future<void> setSoundEnabled(bool enabled) async {
    settings = settings.copyWithSoundEnabled(enabled);
  }

  @override
  Future<void> setHapticsEnabled(bool enabled) async {
    settings = settings.copyWithHapticsEnabled(enabled);
  }

  @override
  Future<void> resetSettings() async {
    settings = AppSettings.defaults();
    resetCalls += 1;
  }

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {
    settings = settings.copyWithReviewState(
      lastReviewPromptDate: lastReviewPromptDate,
      lastNotNowDate: lastNotNowDate,
      meaningfulInteractionCount: meaningfulInteractionCount,
      totalUsageTimeSeconds: totalUsageTimeSeconds,
    );
  }
}

/// Repository whose [getSettings] always fails — exercises the load error
/// path (the screen's retry affordance feeds off this state).
class _FailingLoadRepository implements SettingsRepository {
  const _FailingLoadRepository();

  @override
  Future<AppSettings> getSettings() async =>
      throw const StorageFailure(message: 'read failed');

  @override
  Future<void> setThemeMode(AppThemeMode mode) async {}

  @override
  Future<void> setLocale(AppLanguage language) async {}

  @override
  Future<void> setOnboardingCompleted(bool completed) async {}

  @override
  Future<void> setSoundEnabled(bool enabled) async {}

  @override
  Future<void> setHapticsEnabled(bool enabled) async {}

  @override
  Future<void> resetSettings() async {}

  @override
  Future<void> updateReviewState({
    DateTime? lastReviewPromptDate,
    DateTime? lastNotNowDate,
    int? meaningfulInteractionCount,
    int? totalUsageTimeSeconds,
  }) async {}
}

void main() {
  late _FakeSettingsRepository repository;
  late FakeAnalyticsService analytics;
  late ProviderContainer container;

  setUp(() {
    repository = _FakeSettingsRepository();
    analytics = FakeAnalyticsService();
    container = createTestContainer(overrides: [
      RepositoryProviders.settingsRepository.overrideWithValue(repository),
      ServiceProviders.analyticsService.overrideWithValue(analytics),
    ]);
  });

  group('initial state', () {
    test('builds in the initial loading state', () {
      expect(container.read(settingsControllerProvider), SettingsState.initial());
      expect(container.read(settingsControllerProvider).isLoading, isTrue);
    });
  });

  group('load', () {
    test('applies the persisted settings when the read succeeds', () async {
      repository.settings = const AppSettings(
        themeMode: AppThemeMode.dark,
        language: AppLanguage.english,
        onboardingCompleted: true,
        soundEnabled: false,
        hapticsEnabled: false,
      );

      await container.read(settingsControllerProvider.notifier).load();

      final state = container.read(settingsControllerProvider);
      expect(state.settings, repository.settings);
      expect(state.isLoading, isFalse);
      expect(state.hasError, isFalse);
    });

    test('surfaces the failure but still resolves the loading flag',
        () async {
      container = createTestContainer(overrides: [
        RepositoryProviders.settingsRepository
            .overrideWithValue(const _FailingLoadRepository()),
        ServiceProviders.analyticsService.overrideWithValue(analytics),
      ]);

      await container.read(settingsControllerProvider.notifier).load();

      final state = container.read(settingsControllerProvider);
      expect(state.settings, AppSettings.defaults());
      expect(state.isLoading, isFalse);
      expect(state.hasError, isTrue);
      expect(state.error, isA<StorageFailure>());
    });
  });

  group('mutations', () {
    test('setThemeMode applies optimistically and persists', () async {
      await container.read(settingsControllerProvider.notifier)
          .setThemeMode(AppThemeMode.dark);

      final state = container.read(settingsControllerProvider);
      expect(state.settings.themeMode, AppThemeMode.dark);
      expect(repository.settings.themeMode, AppThemeMode.dark);
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.themeModeChanged),
      );
    });

    test('setSoundEnabled applies optimistically and persists', () async {
      await container.read(settingsControllerProvider.notifier)
          .setSoundEnabled(false);

      expect(
        container.read(settingsControllerProvider).settings.soundEnabled,
        isFalse,
      );
      expect(repository.settings.soundEnabled, isFalse);
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.soundChanged),
      );
    });

    test('setHapticsEnabled applies optimistically and persists', () async {
      await container.read(settingsControllerProvider.notifier)
          .setHapticsEnabled(false);

      expect(
        container.read(settingsControllerProvider).settings.hapticsEnabled,
        isFalse,
      );
      expect(repository.settings.hapticsEnabled, isFalse);
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.hapticsChanged),
      );
    });

    test('setLanguage applies optimistically and persists', () async {
      await container.read(settingsControllerProvider.notifier)
          .setLanguage(AppLanguage.english);

      expect(
        container.read(settingsControllerProvider).settings.language,
        AppLanguage.english,
      );
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.languageChanged),
      );
    });

    test('setOnboardingCompleted applies optimistically and persists',
        () async {
      await container.read(settingsControllerProvider.notifier)
          .setOnboardingCompleted(true);

      expect(
        container.read(settingsControllerProvider).settings.onboardingCompleted,
        isTrue,
      );
      expect(repository.settings.onboardingCompleted, isTrue);
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.onboardingChanged),
      );
    });

    test('a failed write reverts to the previous value and surfaces the error',
        () async {
      repository.failNextWrite = true;

      await container.read(settingsControllerProvider.notifier)
          .setThemeMode(AppThemeMode.dark);

      final state = container.read(settingsControllerProvider);
      expect(state.settings.themeMode, AppThemeMode.light);
      expect(state.hasError, isTrue);
      expect(state.error, isA<StorageFailure>());
      expect(repository.settings.themeMode, AppThemeMode.light);
      expect(
        analytics.recorded.map((e) => e.name),
        isNot(contains(SettingsAnalyticsEvents.themeModeChanged)),
      );
    });

    test('a mutation after a previous failure clears the stale error',
        () async {
      repository.failNextWrite = true;
      await container.read(settingsControllerProvider.notifier)
          .setThemeMode(AppThemeMode.dark);
      expect(container.read(settingsControllerProvider).hasError, isTrue);

      await container.read(settingsControllerProvider.notifier)
          .setSoundEnabled(false);

      final state = container.read(settingsControllerProvider);
      expect(state.hasError, isFalse);
      expect(state.settings.soundEnabled, isFalse);
    });
  });

  group('resetSettings', () {
    test('restores defaults, persists them and records the reset event',
        () async {
      await container.read(settingsControllerProvider.notifier)
          .setThemeMode(AppThemeMode.dark);
      await container.read(settingsControllerProvider.notifier).resetSettings();

      final state = container.read(settingsControllerProvider);
      expect(state.settings, AppSettings.defaults());
      expect(repository.settings, AppSettings.defaults());
      expect(repository.resetCalls, 1);
      expect(
        analytics.recorded.map((e) => e.name),
        contains(SettingsAnalyticsEvents.reset),
      );
    });
  });

  group('themeProvider wiring', () {
    test('themeProvider consumes the controller state', () async {
      expect(container.read(themeProvider), AppThemeMode.light);

      await container.read(settingsControllerProvider.notifier)
          .setThemeMode(AppThemeMode.dark);

      expect(container.read(themeProvider), AppThemeMode.dark);
    });
  });

  group('widget tree', () {
    testWidgets('a theme change flows controller → provider → UI',
        (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            RepositoryProviders.settingsRepository.overrideWithValue(repository),
            ServiceProviders.analyticsService.overrideWithValue(analytics),
          ],
          child: const MaterialApp(home: _ThemeHarness()),
        ),
      );

      expect(find.text('theme:system'), findsOneWidget);

      await tester.tap(find.text('go dark'));
      await tester.pumpAndSettle();

      expect(find.text('theme:dark'), findsOneWidget);
      expect(repository.settings.themeMode, AppThemeMode.dark);
    });
  });
}

/// Renders the theme mode coming from [themeProvider] and offers a button
/// that flips it via the Settings controller — mirrors how `app.dart`
/// feeds `MaterialApp.router`.
class _ThemeHarness extends ConsumerWidget {
  const _ThemeHarness();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    return Scaffold(
      body: Center(
        child: Text('theme:${theme.name}'),
      ),
      floatingActionButton: TextButton(
        onPressed: () =>
            ref.read(settingsControllerProvider.notifier).setThemeMode(AppThemeMode.dark),
        child: const Text('go dark'),
      ),
    );
  }
}
