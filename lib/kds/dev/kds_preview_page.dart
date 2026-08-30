import 'package:flutter/material.dart';

import '../design_tokens/colors.dart';
import '../design_tokens/durations.dart';
import '../design_tokens/elevation.dart';
import '../design_tokens/gradients.dart';
import '../design_tokens/radius.dart';
import '../design_tokens/shadows.dart';
import '../design_tokens/spacing.dart';
import '../design_tokens/typography.dart';
import '../components/previews/component_previews.dart';

/// Developer-only preview of every Aurora Design System token and
/// component.
///
/// This screen is for internal verification only — it is not part of
/// the product experience (MDS-001 screen inventory) and must never be
/// reachable from a shipping/release build. It is wired behind a
/// debug-only `/dev` route in `app/router/app_router.dart`.
///
/// Two tabs:
///   - Tokens (ETS-02): colors, typography, spacing, radius, elevation,
///     gradients, shadows, animation durations.
///   - Components (ETS-03): every Aurora component, grouped by category,
///     each showing its supported state variants.
class KdsPreviewPage extends StatelessWidget {
  const KdsPreviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('KDS Preview (dev only)'),
          bottom: const TabBar(tabs: [Tab(text: 'Tokens'), Tab(text: 'Components')]),
        ),
        body: const TabBarView(
          children: [_TokenPreviews(), _ComponentPreviews()],
        ),
      ),
    );
  }
}

class _ComponentPreviews extends StatelessWidget {
  const _ComponentPreviews();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(KdsSpacing.md),
      children: const [
        PreviewSection(title: 'Buttons', child: ButtonPreviews()),
        PreviewSection(title: 'Cards', child: CardPreviews()),
        PreviewSection(title: 'Inputs', child: InputPreviews()),
        PreviewSection(title: 'Indicators / Progress', child: IndicatorPreviews()),
        PreviewSection(title: 'Chips', child: ChipPreviews()),
        PreviewSection(title: 'Badges', child: BadgePreviews()),
        PreviewSection(title: 'Avatars', child: AvatarPreviews()),
        PreviewSection(title: 'Images', child: ImagePreviews()),
        PreviewSection(title: 'Navigation / Lists', child: NavigationPreviews()),
        PreviewSection(title: 'Layout — Section Header', child: LayoutPreviews()),
        PreviewSection(title: 'Surfaces', child: SurfacePreviews()),
        PreviewSection(title: 'Empty State', child: EmptyStatePreviews()),
        PreviewSection(title: 'Dialogs / Bottom Sheet', child: DialogPreviews()),
        PreviewSection(title: 'Feedback — Snackbar', child: FeedbackPreviews()),
        PreviewSection(title: 'Animation helpers', child: AnimationPreviews()),
      ],
    );
  }
}

class _TokenPreviews extends StatelessWidget {
  const _TokenPreviews();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(KdsSpacing.md),
      children: [
          _Section(
            title: 'Typography',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Display Large', style: KdsTypography.displayLarge),
                Text('Display', style: KdsTypography.display),
                Text('Headline', style: KdsTypography.headline),
                Text('Title', style: KdsTypography.title),
                Text('Title Small', style: KdsTypography.titleSmall),
                Text('Body', style: KdsTypography.body),
                Text('Body Small', style: KdsTypography.bodySmall),
                Text('Label', style: KdsTypography.label),
                Text('Caption', style: KdsTypography.caption),
              ],
            ),
          ),
          _Section(
            title: 'Colors (Light)',
            child: Wrap(
              spacing: KdsSpacing.sm,
              runSpacing: KdsSpacing.sm,
              children: const [
                _ColorSwatch('primary', KdsLightColors.primary),
                _ColorSwatch('secondary', KdsLightColors.secondary),
                _ColorSwatch('accent', KdsLightColors.accent),
                _ColorSwatch('surface', KdsLightColors.surface),
                _ColorSwatch('surfaceVariant', KdsLightColors.surfaceVariant),
                _ColorSwatch('background', KdsLightColors.background),
                _ColorSwatch('success', KdsLightColors.success),
                _ColorSwatch('warning', KdsLightColors.warning),
                _ColorSwatch('error', KdsLightColors.error),
                _ColorSwatch('info', KdsLightColors.info),
              ],
            ),
          ),
          _Section(
            title: 'Spacing',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final entry in {
                  '2': KdsSpacing.space2,
                  '4': KdsSpacing.space4,
                  '8': KdsSpacing.space8,
                  '12': KdsSpacing.space12,
                  '16': KdsSpacing.space16,
                  '24': KdsSpacing.space24,
                  '32': KdsSpacing.space32,
                  '48': KdsSpacing.space48,
                  '64': KdsSpacing.space64,
                }.entries)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      children: [
                        SizedBox(width: 40, child: Text(entry.key)),
                        Container(
                          height: 12,
                          width: entry.value,
                          color: KdsLightColors.primary,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          _Section(
            title: 'Radius',
            child: Wrap(
              spacing: KdsSpacing.sm,
              runSpacing: KdsSpacing.sm,
              children: [
                _RadiusSwatch('xs', KdsRadius.xs),
                _RadiusSwatch('sm', KdsRadius.sm),
                _RadiusSwatch('md', KdsRadius.md),
                _RadiusSwatch('lg', KdsRadius.lg),
                _RadiusSwatch('xl', KdsRadius.xl),
                _RadiusSwatch('pill', 20, width: 64),
              ],
            ),
          ),
          _Section(
            title: 'Elevation',
            child: Wrap(
              spacing: KdsSpacing.md,
              runSpacing: KdsSpacing.md,
              children: [
                _ElevationSwatch('0', KdsElevation.level0),
                _ElevationSwatch('1', KdsElevation.level1),
                _ElevationSwatch('2', KdsElevation.level2),
                _ElevationSwatch('4', KdsElevation.level4),
                _ElevationSwatch('8', KdsElevation.level8),
                _ElevationSwatch('16', KdsElevation.level16),
              ],
            ),
          ),
          _Section(
            title: 'Gradients',
            child: Column(
              children: [
                for (final entry in KdsGradients.all.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: KdsSpacing.sm),
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: entry.value as Gradient?,
                        borderRadius: KdsRadius.mdRadius,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        entry.key,
                        style: KdsTypography.label.copyWith(
                          color: KdsLightColors.textInverse,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          _Section(
            title: 'Shadows',
            child: Wrap(
              spacing: KdsSpacing.md,
              runSpacing: KdsSpacing.md,
              children: [
                _ShadowSwatch('soft', KdsShadows.soft),
                _ShadowSwatch('medium', KdsShadows.medium),
                _ShadowSwatch('strong', KdsShadows.strong),
                _ShadowSwatch('floating', KdsShadows.floating),
              ],
            ),
          ),
          _Section(
            title: 'Animation durations (tap to preview)',
            child: const _DurationPreview(),
          ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: KdsSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: KdsTypography.title),
          const SizedBox(height: KdsSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: color,
            borderRadius: KdsRadius.smRadius,
            border: Border.all(color: KdsLightColors.divider),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: KdsTypography.caption),
      ],
    );
  }
}

class _RadiusSwatch extends StatelessWidget {
  const _RadiusSwatch(this.label, this.radius, {this.width = 40});

  final String label;
  final double radius;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          width: width,
          decoration: BoxDecoration(
            color: KdsLightColors.primary,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: KdsTypography.caption),
      ],
    );
  }
}

class _ElevationSwatch extends StatelessWidget {
  const _ElevationSwatch(this.label, this.elevation);

  final String label;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          elevation: elevation,
          borderRadius: KdsRadius.mdRadius,
          child: Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: KdsLightColors.card,
              borderRadius: KdsRadius.mdRadius,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: KdsTypography.caption),
      ],
    );
  }
}

class _ShadowSwatch extends StatelessWidget {
  const _ShadowSwatch(this.label, this.shadow);

  final String label;
  final List<BoxShadow> shadow;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: KdsLightColors.card,
            borderRadius: KdsRadius.mdRadius,
            boxShadow: shadow,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: KdsTypography.caption),
      ],
    );
  }
}

class _DurationPreview extends StatefulWidget {
  const _DurationPreview();

  @override
  State<_DurationPreview> createState() => _DurationPreviewState();
}

class _DurationPreviewState extends State<_DurationPreview> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: KdsDurations.normal,
        height: 40,
        width: _expanded ? 200 : 80,
        decoration: BoxDecoration(
          color: KdsLightColors.accent,
          borderRadius: KdsRadius.mdRadius,
        ),
        alignment: Alignment.center,
        child: const Text(
          'Tap me',
          style: TextStyle(color: KdsLightColors.textInverse),
        ),
      ),
    );
  }
}
