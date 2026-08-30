import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../router/app_router.dart';

/// Exposes the app-wide [GoRouter] instance to the widget tree.
///
/// A plain [Provider] (not a Notifier) is sufficient here since the router
/// configuration itself does not change at runtime in this foundation
/// milestone — only the routes it resolves to will grow in later
/// milestones.
final routerProvider = Provider<GoRouter>((ref) => buildAppRouter());
