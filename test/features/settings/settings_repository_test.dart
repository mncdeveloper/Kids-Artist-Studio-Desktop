import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/datasources/settings_datasource.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/repositories/settings_repository_impl.dart';

/// Feature-01 — Settings repository tests.
///
/// Drives [SettingsRepositoryImpl] through an in-memory fake datasource,
/// proving the default-when-missing behavior, the read-modify-write of each
/// `set*` method, reset-to-defaults, and the ETS-06 AppException → Failure
/// boundary ([FailureMapper]) at the repository edge.
class _FakeSettingsDatasource implements SettingsDatasource {
  _FakeSettingsDatasource({this.stored});

  AppSettings? stored;

  @override
  Future<AppSettings?> getSettings() async => stored;

  @override
  Future<void> putSettings(AppSettings settings) async {
    stored = settings;
  }
}

/// Datasource that always throws an [AppException] — simulates Hive I/O
/// failure so the repository's Failure mapping is exercised.
class _ThrowingSettingsDatasource implements SettingsDatasource {
  @override
  Future<AppSettings?> getSettings() async =>
      throw const DataSourceException('disk read failed');

  @override
  Future<void> putSettings(AppSettings settings) async =>
      throw const DataSourceException('disk write failed');
}

void main() {
  group('getSettings', () {
    test('returns defaults when nothing has been stored', () async {
      final repository =
          SettingsRepositoryImpl(datasource: _FakeSettingsDatasource());

      final settings = await repository.getSettings();
      expect(settings, AppSettings.defaults());
    });

    test('returns the persisted settings when stored', () async {
      const stored = AppSettings(
        themeMode: AppThemeMode.dark,
        language: AppLanguage.english,
        onboardingCompleted: true,
        soundEnabled: false,
        hapticsEnabled: true,
      );
      final repository =
          SettingsRepositoryImpl(datasource: _FakeSettingsDatasource(stored: stored));

      expect(await repository.getSettings(), stored);
    });
  });

  group('setters persist a read-modify-write of the whole row', () {
    late _FakeSettingsDatasource datasource;
    late SettingsRepositoryImpl repository;

    setUp(() {
      datasource = _FakeSettingsDatasource();
      repository = SettingsRepositoryImpl(datasource: datasource);
    });

    test('setThemeMode updates only the theme, preserving other fields',
        () async {
      await repository.setThemeMode(AppThemeMode.dark);

      expect(datasource.stored?.themeMode, AppThemeMode.dark);
      expect(datasource.stored?.language, AppLanguage.system);
      expect(datasource.stored?.soundEnabled, isTrue);
    });

    test('setLocale updates only the language, preserving other fields',
        () async {
      await repository.setLocale(AppLanguage.english);

      expect(datasource.stored?.language, AppLanguage.english);
      expect(datasource.stored?.themeMode, AppThemeMode.light);
    });

    test('setSoundEnabled updates only sound, preserving other fields',
        () async {
      await repository.setSoundEnabled(false);

      expect(datasource.stored?.soundEnabled, isFalse);
      expect(datasource.stored?.hapticsEnabled, isTrue);
    });

    test('setHapticsEnabled updates only haptics, preserving other fields',
        () async {
      await repository.setHapticsEnabled(false);

      expect(datasource.stored?.hapticsEnabled, isFalse);
      expect(datasource.stored?.soundEnabled, isTrue);
    });

    test('setOnboardingCompleted updates only onboarding, preserving others',
        () async {
      await repository.setOnboardingCompleted(true);

      expect(datasource.stored?.onboardingCompleted, isTrue);
      expect(datasource.stored?.soundEnabled, isTrue);
    });

    test('a setter is not a destructive write when nothing is stored yet',
        () async {
      await repository.setThemeMode(AppThemeMode.light);

      expect(datasource.stored, const AppSettings(
        themeMode: AppThemeMode.light,
        language: AppLanguage.system,
        onboardingCompleted: false,
        soundEnabled: true,
        hapticsEnabled: true,
      ));
    });
  });

  group('resetSettings', () {
    test('persists the defaults, wiping any stored preferences', () async {
      final datasource =
          _FakeSettingsDatasource(stored: AppSettings.defaults());
      final repository = SettingsRepositoryImpl(datasource: datasource);

      await repository.setThemeMode(AppThemeMode.dark);
      await repository.resetSettings();

      expect(datasource.stored, AppSettings.defaults());
    });
  });

  group('error boundary (ETS-06)', () {
    test('a datasource failure surfaces as StorageFailure on getSettings',
        () async {
      final repository =
          SettingsRepositoryImpl(datasource: _ThrowingSettingsDatasource());

      await expectLater(
        repository.getSettings(),
        throwsA(isA<StorageFailure>()),
      );
    });

    test('a datasource failure surfaces as StorageFailure on a setter',
        () async {
      final repository =
          SettingsRepositoryImpl(datasource: _ThrowingSettingsDatasource());

      await expectLater(
        repository.setThemeMode(AppThemeMode.dark),
        throwsA(isA<StorageFailure>()),
      );
    });

    test('a datasource failure surfaces as StorageFailure on resetSettings',
        () async {
      final repository =
          SettingsRepositoryImpl(datasource: _ThrowingSettingsDatasource());

      await expectLater(
        repository.resetSettings(),
        throwsA(isA<StorageFailure>()),
      );
    });
  });
}
