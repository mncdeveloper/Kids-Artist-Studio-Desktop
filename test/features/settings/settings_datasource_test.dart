import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kids_draw_pro/app/localization/app_language.dart';
import 'package:kids_draw_pro/app/theme/theme_manager.dart';
import 'package:kids_draw_pro/core/constants/hive_box_names.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/datasources/hive_settings_datasource.dart';
import 'package:kids_draw_pro/features/settings/infrastructure/models/app_settings_model.dart';
import '../../support/support.dart';

/// Feature-01 — Settings datasource tests.
///
/// Exercises the real [HiveSettingsDatasource] against a temp-directory Hive
/// box (via the ETS-12 harness). The `app_settings` box is opened as
/// `Box<dynamic>` exactly as `HiveInitializer.openBoxes()` does at boot.
void main() {
  useTempHive();

  setUpAll(() {
    // Registered once per test isolate — Hive throws on a second
    // registration of the same typeId.
    Hive.registerAdapter(AppSettingsModelAdapter());
  });

  late Box<dynamic> box;
  const datasource = HiveSettingsDatasource();

  setUp(() async {
    box = await Hive.openBox<dynamic>(HiveBoxNames.appSettings);
    await box.clear();
  });

  const darkSettings = AppSettings(
    themeMode: AppThemeMode.dark,
    language: AppLanguage.english,
    onboardingCompleted: true,
    soundEnabled: false,
    hapticsEnabled: false,
  );

  test('getSettings returns null when nothing has been stored', () async {
    expect(await datasource.getSettings(), isNull);
  });

  test('putSettings then getSettings round-trips every field', () async {
    await datasource.putSettings(darkSettings);

    final read = await datasource.getSettings();
    expect(read, isNotNull);
    expect(read, darkSettings);
  });

  test('putSettings overwrites the previous row (insert-or-replace)',
      () async {
    await datasource.putSettings(AppSettings.defaults());
    await datasource.putSettings(darkSettings);

    expect(await datasource.getSettings(), darkSettings);
  });

  test('the stored row survives a box reopen (persistence)', () async {
    await datasource.putSettings(darkSettings);

    await box.close();
    await Hive.openBox<dynamic>(HiveBoxNames.appSettings);

    final read = await datasource.getSettings();
    expect(read, darkSettings);
  });

  test('unknown stored values are read back as null, not thrown', () async {
    await box.put('primary', 'not-a-settings-row');

    expect(await datasource.getSettings(), isNull);
  });
}
