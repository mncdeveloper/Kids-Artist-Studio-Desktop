import 'package:flutter/material.dart';

import '../../kds/components/components.dart';

/// App-level loading state — wraps [AuroraLoading] so call sites in
/// feature code depend on `shared/widgets`, not directly on the KDS
/// component internals, keeping a stable seam for future
/// app-wide loading behavior (e.g. a min-display-time or skeleton mode)
/// without touching every call site.
class AppLoadingView extends StatelessWidget {
  const AppLoadingView({this.label, super.key});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return AuroraLoading(label: label);
  }
}
