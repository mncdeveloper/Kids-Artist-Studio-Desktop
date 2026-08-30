import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/global_error_handler.dart';
import '../core/services/hive_initializer.dart';
import '../core/services/logger_service.dart';
import 'app.dart';

/// Single entry point responsible for standing up the app's foundation
/// before the widget tree is built.
Future<void> bootstrap() async {
  GlobalErrorHandler.runGuarded(() async {
    GlobalErrorHandler.register();

    await _initHive();

    LoggerService.info('Bootstrap complete — launching Kids Artist Studio');

    runApp(
      const ProviderScope(
        child: KidsDrawProApp(),
      ),
    );
  });
}

/// Initializes Hive for local, offline-first storage (ETS-06).
Future<void> _initHive() async {
  await HiveInitializer.initialize();
}
