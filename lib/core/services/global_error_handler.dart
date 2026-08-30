import 'dart:async';

import 'package:flutter/foundation.dart';

import 'logger_service.dart';

/// Wires framework-level and uncaught async errors into [LoggerService].
///
/// This is a foundation skeleton: it only observes and logs errors. It does
/// not present UI, report to a crash service, or attempt recovery — that
/// belongs to a future milestone if/when a crash-reporting package is
/// approved.
class GlobalErrorHandler {
  const GlobalErrorHandler._();

  /// Registers handlers for Flutter framework errors and for errors that
  /// escape the `runZonedGuarded` zone. Must be called once during
  /// [bootstrap] before `runApp`.
  static void register() {
    FlutterError.onError = (FlutterErrorDetails details) {
      LoggerService.error(
        'Flutter framework error',
        error: details.exception,
        stackTrace: details.stack,
      );
      FlutterError.presentError(details);
    };

    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      LoggerService.error(
        'Uncaught platform error',
        error: error,
        stackTrace: stack,
      );
      return true;
    };
  }

  /// Runs [body] inside a guarded zone so that any error not caught by
  /// [FlutterError.onError] (e.g. thrown from an async gap) is still
  /// captured and logged rather than crashing silently.
  static void runGuarded(FutureOr<void> Function() body) {
    runZonedGuarded(
      () async => body(),
      (Object error, StackTrace stack) {
        LoggerService.error(
          'Unhandled zone error',
          error: error,
          stackTrace: stack,
        );
      },
    );
  }
}
