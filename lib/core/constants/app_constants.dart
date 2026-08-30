/// Global, non-feature-specific constants.
///
/// Foundation skeleton only. Feature-specific constants belong inside that
/// feature's own layer, not here.
abstract final class AppConstants {
  static const String appName = 'Kids Artist Studio';

  /// Minimum touch target size per accessibility standards
  /// (MDS-001 §13, PDS-001 §18).
  static const double minTouchTargetDp = 48.0;

  /// Standard screen transition duration bounds (MDS-001 §12).
  static const Duration screenTransitionDuration = Duration(milliseconds: 280);
}
