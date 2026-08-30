import 'package:flutter/foundation.dart';
import 'dart:io' show Platform;

import 'app_info_service.dart';

/// Static implementation of [AppInfoService] (ETS-08).
///
/// Returns hardcoded app metadata derived from the build environment.
/// Used to satisfy the DI seam without adding external package dependencies.
class StaticAppInfoService implements AppInfoService {
  const StaticAppInfoService();

  @override
  Future<AppInfo> getAppInfo() async {
    // Simulate minor network/IO delay
    await Future<void>.delayed(const Duration(milliseconds: 100));

    return AppInfo(
      appName: 'Kids Artist Studio',
      version: '1.0.1',
      buildNumber: '1',
      platformName: _getPlatformName(),
    );
  }

  String _getPlatformName() {
    if (kIsWeb) return 'web';
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    if (Platform.isMacOS) return 'macos';
    if (Platform.isWindows) return 'windows';
    if (Platform.isLinux) return 'linux';
    return 'unknown';
  }
}
