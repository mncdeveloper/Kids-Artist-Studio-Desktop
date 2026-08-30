import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';
import 'package:kids_draw_pro/core/services/app_info_service.dart';
import 'package:kids_draw_pro/features/studio/domain/entities/studio_greeting.dart';
import 'package:kids_draw_pro/features/studio/infrastructure/repositories/studio_repository_impl.dart';

class MockAppInfoService extends Mock implements AppInfoService {}

void main() {
  late MockAppInfoService mockAppInfoService;
  late StudioRepositoryImpl repository;

  setUp(() {
    mockAppInfoService = MockAppInfoService();
    repository = StudioRepositoryImpl(appInfoService: mockAppInfoService);
  });

  group('StudioRepositoryImpl (Feature-02)', () {
    const tAppInfo = AppInfo(
      appName: 'Kids Artist Studio',
      version: '1.0.1',
      buildNumber: '1',
      platformName: 'android',
    );

    test('getGreeting returns a greeting with the app name from AppInfoService', () async {
      // Arrange
      when(() => mockAppInfoService.getAppInfo()).thenAnswer((_) async => tAppInfo);

      // Act
      final result = await repository.getGreeting();

      // Assert
      expect(
        result,
        const StudioGreeting(
          message: "Let's create something amazing!",
          appName: 'Kids Artist Studio',
        ),
      );
      verify(() => mockAppInfoService.getAppInfo()).called(1);
    });

    test('getGreeting maps PlatformOperationException to StorageFailure (ETS-10)', () async {
      // Arrange
      when(() => mockAppInfoService.getAppInfo())
          .thenThrow(const PlatformOperationException('failed to read package info'));

      // Act & Assert
      await expectLater(
        repository.getGreeting(),
        throwsA(isA<StorageFailure>()),
      );
    });

    test('getGreeting maps unknown error to UnknownFailure (ETS-10)', () async {
      // Arrange
      when(() => mockAppInfoService.getAppInfo()).thenThrow(Exception('unknown'));

      // Act & Assert
      await expectLater(
        repository.getGreeting(),
        throwsA(isA<UnknownFailure>()),
      );
    });
  });
}
