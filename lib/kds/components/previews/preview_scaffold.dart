import 'package:flutter/material.dart';

import '../../design_tokens/spacing.dart';
import '../../design_tokens/typography.dart';
import '../../theme/dark_theme.dart';
import '../../theme/light_theme.dart';

/// Shared layout primitives for the `/dev` KDS preview page
/// (ETS-03 §"PREVIEW SYSTEM"). Not part of the product experience.

/// A titled section within the component preview gallery.
class PreviewSection extends StatelessWidget {
  const PreviewSection({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: KdsSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: KdsTypography.headline),
          const SizedBox(height: KdsSpacing.md),
          child,
        ],
      ),
    );
  }
}

/// A labeled row of state variants (default / disabled / loading /
/// small / large, etc.) for a single component, laid out with wrapping.
class PreviewVariantRow extends StatelessWidget {
  const PreviewVariantRow({required this.variants, super.key});

  final Map<String, Widget> variants;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: KdsSpacing.lg,
      runSpacing: KdsSpacing.md,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final entry in variants.entries)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(entry.key, style: KdsTypography.caption),
              const SizedBox(height: KdsSpacing.xs),
              entry.value,
            ],
          ),
      ],
    );
  }
}

/// Renders [builder] once under the Aurora light theme and once under
/// the Aurora dark theme, side by side — the generic mechanism that
/// satisfies the "light mode / dark mode" preview requirement for every
/// component without duplicating theme-wrapping logic per section.
class PreviewLightDark extends StatelessWidget {
  const PreviewLightDark({required this.builder, super.key});

  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: KdsSpacing.lg,
      runSpacing: KdsSpacing.md,
      children: [
        _ThemedSwatch(themeData: kdsLightTheme, label: 'Light', builder: builder),
        _ThemedSwatch(themeData: kdsDarkTheme, label: 'Dark', builder: builder),
      ],
    );
  }
}

class _ThemedSwatch extends StatelessWidget {
  const _ThemedSwatch({required this.themeData, required this.label, required this.builder});

  final ThemeData themeData;
  final String label;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: KdsTypography.caption),
        const SizedBox(height: KdsSpacing.xs),
        Theme(
          data: themeData,
          child: Container(
            padding: const EdgeInsets.all(KdsSpacing.md),
            color: themeData.scaffoldBackgroundColor,
            child: Builder(builder: builder),
          ),
        ),
      ],
    );
  }
}
