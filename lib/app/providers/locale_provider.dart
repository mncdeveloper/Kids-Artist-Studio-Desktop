import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/presentation/controllers/settings_controller.dart';
import '../localization/app_language.dart';

/// Provides the current [Locale] to the app.
///
/// Watches [settingsControllerProvider] to resolve either the user-selected
/// language or the system default.
final localeProvider = Provider<Locale?>((ref) {
  final settings = ref.watch(settingsControllerProvider).settings;
  final appLanguage = settings.language;

  if (appLanguage == AppLanguage.system) {
    // Return null to let MaterialApp use the system locale
    return null;
  }

  return appLanguage.locale;
});
