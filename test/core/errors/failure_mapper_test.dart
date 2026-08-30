import 'package:flutter_test/flutter_test.dart';
import 'package:kids_draw_pro/core/errors/failure.dart';
import 'package:kids_draw_pro/core/errors/failure_mapper.dart';
import 'package:kids_draw_pro/core/exceptions/app_exception.dart';

void main() {
  group('FailureMapper.toFailure', () {
    test('maps CacheException to NotFoundFailure, preserving the message', () {
      final failure =
          FailureMapper.toFailure(const CacheException('item not here'));
      expect(failure, const NotFoundFailure(message: 'item not here'));
    });

    test('maps DataSourceException to StorageFailure, preserving the message',
        () {
      final failure =
          FailureMapper.toFailure(const DataSourceException('hive write broke'));
      expect(failure, const StorageFailure(message: 'hive write broke'));
    });

    test('maps PlatformOperationException to StorageFailure', () {
      final failure =
          FailureMapper.toFailure(const PlatformOperationException('oops'));
      expect(failure, const StorageFailure(message: 'oops'));
    });

    test('maps unknown errors to UnknownFailure (never rethrown)', () {
      final failure = FailureMapper.toFailure(StateError('surprise'));
      expect(failure, const UnknownFailure());
    });
  });
}
