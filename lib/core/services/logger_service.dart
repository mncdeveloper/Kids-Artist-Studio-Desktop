import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Centralized logging service.
///
/// Per PDS-001 §19:
///   - Development: structured, verbose logging.
///   - Release: silent (no debug output).
///
/// Never call `print()` directly anywhere in the codebase — always route
/// through [LoggerService] so release builds stay silent.
class LoggerService {
  const LoggerService._();

  static const String _defaultTag = 'KidsArtistStudio';

  /// General informational log. No-op in release builds.
  static void info(String message, {String tag = _defaultTag}) {
    if (!kReleaseMode) {
      developer.log(message, name: tag, level: 800);
    }
  }

  /// Warning-level log. No-op in release builds.
  static void warning(String message, {String tag = _defaultTag}) {
    if (!kReleaseMode) {
      developer.log(message, name: tag, level: 900);
    }
  }

  /// Error-level log, optionally including the triggering error and stack
  /// trace. No-op in release builds.
  static void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    String tag = _defaultTag,
  }) {
    if (!kReleaseMode) {
      developer.log(
        message,
        name: tag,
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
