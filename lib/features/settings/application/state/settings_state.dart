import 'package:equatable/equatable.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/app_settings.dart';

/// The Settings feature's presentation state (Feature-01).
///
/// Settings is a persisted preferences object that is mutated in place
/// rather than fetched-and-rendered as a list, so it uses a purpose-built
/// state (current [settings] + [isLoading] + optional [error]) instead of
/// the generic `ViewState<T>` that list/query features use (ETS-05). The
/// error is still typed to [Failure] — never a raw exception — and the
/// controller wraps every repository call in `ViewState.guard`, so the
/// ETS-05 error contract is preserved.
class SettingsState extends Equatable {
  const SettingsState({
    required this.settings,
    this.isLoading = false,
    this.error,
  });

  /// State before the persisted settings have been read.
  factory SettingsState.initial() => SettingsState(
        settings: AppSettings.defaults(),
        isLoading: true,
      );

  /// The currently applied app preferences.
  final AppSettings settings;

  /// True while the initial persisted settings are being read.
  final bool isLoading;

  /// The last failure (e.g. a failed save), when any.
  final Failure? error;

  bool get hasError => error != null;

  SettingsState copyWith({
    AppSettings? settings,
    bool? isLoading,
    Failure? error,
    bool clearError = false,
  }) {
    return SettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }

  @override
  List<Object?> get props => [settings, isLoading, error];
}
