import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';

/// Standardized Aurora page scaffold: wraps Flutter's `Scaffold` with a
/// `SafeArea` and token-driven default content padding, so individual
/// screens don't each re-derive the same boilerplate.
///
/// Added in ETS-04 (the App Shell milestone references this widget for
/// every placeholder page) — it was not part of the ETS-03 Component
/// Library spec, so it lives alongside the other scaffold-like surfaces
/// in `surfaces/`.
///
/// Background color is intentionally left to `ThemeData.scaffoldBackgroundColor`
/// (already sourced from `KdsLightColors.background` / `KdsDarkColors.background`
/// — see `kds/theme/`) rather than being re-specified here.
class AuroraScaffold extends StatelessWidget {
  const AuroraScaffold({
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.padding = const EdgeInsets.all(KdsSpacing.md),
    this.bottomPadding = 0,
    this.safeArea = true,
    super.key,
  });

  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final EdgeInsets padding;
  final double bottomPadding;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    final effectivePadding = padding.copyWith(
      bottom: padding.bottom + bottomPadding,
    );
    final content = Padding(padding: effectivePadding, child: body);

    return Scaffold(
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      floatingActionButton: floatingActionButton,
      body: safeArea ? SafeArea(child: content) : content,
    );
  }
}
