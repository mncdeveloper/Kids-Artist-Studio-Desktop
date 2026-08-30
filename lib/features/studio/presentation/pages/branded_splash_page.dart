import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../../../kds/kds.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';

/// Branded startup splash screen (Release 1).
///
/// Displays the official logo, app name, and tagline before transitioning
/// to the main application shell.
class BrandedSplashPage extends ConsumerStatefulWidget {
  const BrandedSplashPage({super.key});

  @override
  ConsumerState<BrandedSplashPage> createState() => _BrandedSplashPageState();
}

class _BrandedSplashPageState extends ConsumerState<BrandedSplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // Phase R1: Ensure settings are loaded before making routing decision
    await ref.read(settingsControllerProvider.notifier).load();
    final settings = ref.read(settingsControllerProvider).settings;

    // Short aesthetic delay to ensure the branding is visible (Release 1 requirement)
    // while remaining fast and avoid artificial "long" delays.
    // Reduced from 1500ms to 1200ms for better responsiveness.
    await Future.delayed(const Duration(milliseconds: 1200));
    
    if (mounted) {
      if (settings.onboardingCompleted) {
        context.goNamed('root');
      } else {
        context.goNamed('onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screenWidth = MediaQuery.of(context).size.width;
    final logoWidth = screenWidth * 0.35; // Slightly larger for better visual impact
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Branded Logo
            Image.asset(
              'assets/icons/app_logo_new.png',
              width: logoWidth,
              height: logoWidth,
              fit: BoxFit.contain,
            ).animate().scale(
                  duration: 600.ms,
                  curve: Curves.easeOutBack,
                  begin: const Offset(0.8, 0.8),
                ).fadeIn(duration: 400.ms),
            
            const SizedBox(height: KdsSpacing.lg),
            
            // App Name
            Text(
              l10n.appName,
              style: KdsTypography.display.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
            
            const SizedBox(height: KdsSpacing.xs),
            
            // Tagline
            Text(
              'Draw • Color • Learn',
              style: KdsTypography.titleSmall.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.6),
                letterSpacing: 1.2,
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}
