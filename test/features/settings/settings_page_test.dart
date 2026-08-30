import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:kids_draw_pro/app/providers/repository_providers.dart';
import 'package:kids_draw_pro/app/providers/service_providers.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/features/settings/domain/repositories/settings_repository.dart';
import 'package:kids_draw_pro/features/settings/presentation/pages/settings_page.dart';
import 'package:kids_draw_pro/features/settings/domain/entities/app_settings.dart';
import '../../support/support.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}
class MockAppInfoService extends Mock implements AppInfoService {}

void main() {
  late MockSettingsRepository mockRepository;
  late MockAppInfoService mockAppInfoService;
  late FakeAnalyticsService fakeAnalytics;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  setUp(() {
    mockRepository = MockSettingsRepository();
    mockAppInfoService = MockAppInfoService();
    fakeAnalytics = FakeAnalyticsService();

    when(() => mockRepository.getSettings())
        .thenAnswer((_) async => AppSettings.defaults());
    when(() => mockAppInfoService.getAppInfo()).thenAnswer(
      (_) async => const AppInfo(
        appName: 'Kids Artist Studio',
        version: '1.0.1',
        buildNumber: '1',
        platformName: 'android',
      ),
    );
  });

  Future<void> pumpSettingsPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          RepositoryProviders.settingsRepository.overrideWithValue(mockRepository),
          ServiceProviders.appInfoService.overrideWithValue(mockAppInfoService),
          ServiceProviders.analyticsService.overrideWithValue(fakeAnalytics),
        ],
        child: const LocalizationTestWrapper(
          child: SettingsPage(),
        ),
      ),
    );
    await tester.pump(); 
    await tester.pumpAndSettle();
  }

  testWidgets('SettingsPage renders all sections correctly', (tester) async {
    await pumpSettingsPage(tester);

    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Language'), findsAtLeastNWidgets(1)); 
    expect(find.text('Sounds & Feedback'), findsOneWidget);
    expect(find.text('Data'), findsWidgets);
    expect(find.text('About / More'), findsOneWidget);
    expect(find.text('Information'), findsOneWidget);
  });

  testWidgets('SettingsPage displays app information', (tester) async {
    await pumpSettingsPage(tester);

    expect(find.text('Version'), findsWidgets);
    expect(find.text('1.0.1'), findsOneWidget);
    expect(find.text('Platform'), findsWidgets);
    expect(find.text('android'), findsOneWidget);
  });

  testWidgets('SettingsPage displays external links in About section', (tester) async {
    await pumpSettingsPage(tester);

    expect(find.text('Similar Apps'), findsOneWidget);
    expect(find.text('More Apps from MNC Developer'), findsOneWidget);
    expect(find.text('Questions or Suggestions?'), findsOneWidget);
  });

  testWidgets('SettingsPage reacts to sound toggle interaction', (tester) async {
    await pumpSettingsPage(tester);

    final soundSwitch = find.byType(Switch).first;
    expect(tester.widget<Switch>(soundSwitch).value, isTrue);

    when(() => mockRepository.setSoundEnabled(false)).thenAnswer((_) async {});
    
    await tester.tap(soundSwitch);
    await tester.pumpAndSettle();

    verify(() => mockRepository.setSoundEnabled(false)).called(1);
  });
}
