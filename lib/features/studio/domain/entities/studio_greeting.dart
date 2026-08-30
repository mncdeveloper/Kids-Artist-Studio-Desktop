import 'package:equatable/equatable.dart';

/// A friendly, kid-oriented greeting for the Studio dashboard (ETS-10
/// contract).
///
/// Owned by the Studio feature and derived at runtime by
/// [StudioRepository.getGreeting] from app metadata (e.g. app name) — it
/// is never persisted. The exact greeting copy/wording is a UI concern
/// decided by the Studio feature milestone.
class StudioGreeting extends Equatable {
  const StudioGreeting({required this.message, required this.appName});

  /// The greeting text (e.g. "Let's create something amazing!").
  final String message;

  /// The app display name, surfaced for branding in the header.
  final String appName;

  @override
  List<Object?> get props => [message, appName];
}
