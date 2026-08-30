import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/presentation/controllers/settings_controller.dart';
import '../theme/theme_manager.dart';

/// Holds the current [AppThemeMode] selection.
///
/// Since Feature-01 wired the Settings feature, this provider *consumes*
/// the Settings controller state (the wiring `SettingsRepository`'s contract
/// documented): [ThemeModeController.build] watches `settingsControllerProvider`
/// and returns the applied theme mode, so changing it in Settings propagates
/// to `MaterialApp.router` automatically and the persisted theme applies on
/// launch. Until the Settings controller has finished loading, the state
/// falls back to [AppSettings] defaults (system).
class ThemeModeController extends Notifier<AppThemeMode> {
  @override
  AppThemeMode build() => ref.watch(settingsControllerProvider).settings.themeMode;
}

final themeProvider =
    NotifierProvider<ThemeModeController, AppThemeMode>(ThemeModeController.new);
