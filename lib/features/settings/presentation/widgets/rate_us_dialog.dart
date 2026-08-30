import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../../../kds/kds.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../controllers/settings_controller.dart';

/// Polished, child-friendly "Rate Us" dialog (Release 1).
class RateUsDialog extends ConsumerWidget {
  const RateUsDialog({super.key});

  static Future<void> show(BuildContext context, WidgetRef ref) {
    // Record that the prompt was shown (Feature-R1)
    ref.read(settingsControllerProvider.notifier).recordReviewPromptShown();
    
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const RateUsDialog(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    return Dialog(
      backgroundColor: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: KdsRadius.lgRadius),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(KdsSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Visual Header
              const Text('⭐', style: TextStyle(fontSize: 48)),
              const SizedBox(height: KdsSpacing.md),

              // Content
              Text(
                l10n.rateUsTitle,
                textAlign: TextAlign.center,
                style: KdsTypography.title.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: KdsSpacing.sm),
              Text(
                l10n.rateUsMessage,
                textAlign: TextAlign.center,
                style: KdsTypography.body.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.75),
                ),
              ),
              const SizedBox(height: KdsSpacing.xl),

              // Primary Action
              AuroraButton(
                label: l10n.rateUsAction,
                onPressed: () => _handleRateUs(context, ref),
                fullWidth: true,
                gradient: true,
                icon: Icons.star_rounded,
              ),
              const SizedBox(height: KdsSpacing.sm),

              // Secondary Action
              AuroraGhostButton(
                label: l10n.rateUsNotNow,
                onPressed: () {
                  ref.read(settingsControllerProvider.notifier).recordNotNow();
                  Navigator.of(context).pop();
                },
                fullWidth: true,
              ),

              const SizedBox(height: KdsSpacing.lg),
              const AuroraDivider(),
              const SizedBox(height: KdsSpacing.lg),

              // Similar Apps Section
              Text(
                l10n.rateUsSimilarApps,
                style: KdsTypography.label.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: KdsSpacing.md),

              Row(
                children: [
                  Expanded(
                    child: _SimilarAppCard(
                      name: 'Kids Draw Pro',
                      logoAsset: 'assets/icons/kids_draw_pro_logo.png',
                      url: 'https://play.google.com/store/apps/details?id=com.mncdev.kidsdrawing1',
                    ),
                  ),
                  const SizedBox(width: KdsSpacing.md),
                  Expanded(
                    child: _SimilarAppCard(
                      name: 'Kiddolearn',
                      logoAsset: 'assets/icons/kiddolearn_logo.png',
                      url: 'https://play.google.com/store/apps/details?id=com.mncdev.kiddolearn',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleRateUs(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(settingsControllerProvider.notifier);
    if (await ParentalGate.show(context)) {
      if (context.mounted) {
        Navigator.of(context).pop();
        
        if (!kIsWeb && Platform.isWindows) {
          // Windows: Native review prompt not supported on desktop by the plugin.
          // Direct to placeholder for Microsoft Store (Phase 1).
          // TODO: Replace with official Microsoft Store URL when available.
          final uri = Uri.parse('https://www.mncdeveloper.site/kids-artist-studio');
          try {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } catch (_) {
            // Silently fail if launcher fails, consistent with existing behavior
          }
        } else {
          await notifier.requestReview();
        }
      }
    }
  }
}

class _SimilarAppCard extends ConsumerWidget {
  const _SimilarAppCard({
    required this.name,
    required this.logoAsset,
    required this.url,
  });

  final String name;
  final String logoAsset;
  final String url;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    // Platform-aware URL for similar apps
    final effectiveUrl = (!kIsWeb && Platform.isWindows)
        ? 'https://www.mncdeveloper.site/apps' // Placeholder for Windows
        : url;

    return InkWell(
      onTap: () => _handleAppTap(context, effectiveUrl),
      borderRadius: KdsRadius.mdRadius,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.sm),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: KdsRadius.smRadius,
              child: Image.asset(
                logoAsset,
                width: 48,
                height: 48,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: KdsSpacing.xs),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: KdsTypography.caption.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleAppTap(BuildContext context, String effectiveUrl) async {
    final l10n = AppLocalizations.of(context)!;
    if (await ParentalGate.show(context)) {
      final uri = Uri.parse(effectiveUrl);
      try {
        final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (!launched && context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.commonCouldNotOpenLink,
            variant: AuroraSnackBarVariant.error,
          );
        }
      } catch (e) {
        if (context.mounted) {
          AuroraSnackBar.show(
            context,
            message: l10n.commonErrorOccurred,
            variant: AuroraSnackBarVariant.error,
          );
        }
      }
    }
  }
}
