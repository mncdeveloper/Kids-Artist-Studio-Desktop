import 'package:flutter/foundation.dart';

/// Build/environment-level configuration.
///
/// Per PDS-001 §16, only Debug and Release variants exist for v2 — no
/// dev/staging/prod flavors. This class exists so that call sites don't
/// need to reference `kReleaseMode` directly, keeping the door open for
/// flavors later without touching feature code.
abstract final class AppConfig {
  static bool get isRelease => kReleaseMode;
  static bool get isDebug => kDebugMode;
}
