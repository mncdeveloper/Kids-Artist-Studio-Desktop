import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';
import '../../../../kds/kds.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';

/// First-launch onboarding/intro experience (Release 1).
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  Future<void> _completeOnboarding() async {
    await ref.read(settingsControllerProvider.notifier).setOnboardingCompleted(true);
    if (mounted) {
      context.goNamed('root');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    final slides = [
      _OnboardingSlideData(
        lottieAsset: 'assets/intro/1_cute_tiger.json',
        title: l10n.onboardingWelcomeTitle,
        subtitle: l10n.onboardingWelcomeSubtitle,
      ),
      _OnboardingSlideData(
        lottieAsset: 'assets/intro/2_loading_cute_kids.json',
        title: l10n.onboardingCreateTitle,
        subtitle: l10n.onboardingCreateSubtitle,
      ),
      _OnboardingSlideData(
        lottieAsset: 'assets/intro/3_child_drawing.json',
        title: l10n.onboardingDrawTitle,
        subtitle: l10n.onboardingDrawSubtitle,
      ),
      _OnboardingSlideData(
        lottieAsset: 'assets/intro/4_cute_dog_learn.json',
        title: l10n.onboardingLearnTitle,
        subtitle: l10n.onboardingLearnSubtitle,
      ),
    ];

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar (Skip)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (_currentPage < slides.length - 1)
                    TextButton(
                      onPressed: _completeOnboarding,
                      child: Text(
                        l10n.onboardingSkipAction,
                        style: KdsTypography.label.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 48), // Spacer to maintain layout
                ],
              ),
            ),

            // Slides
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: slides.length,
                onPageChanged: _onPageChanged,
                itemBuilder: (context, index) {
                  return _OnboardingSlide(data: slides[index]);
                },
              ),
            ),

            // Bottom Navigation
            Padding(
              padding: const EdgeInsets.all(KdsSpacing.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page Indicator
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      slides.length,
                      (index) => _PageIndicator(isActive: _currentPage == index),
                    ),
                  ),
                  
                  const SizedBox(height: KdsSpacing.xl),

                  // Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Back Button
                      if (_currentPage > 0)
                        AuroraOutlinedButton(
                          label: l10n.onboardingBackAction,
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                        )
                      else
                        const SizedBox(width: 100),

                      // Next / Finish Button
                      if (_currentPage < slides.length - 1)
                        AuroraButton(
                          label: l10n.onboardingNextAction,
                          onPressed: () {
                            _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          gradient: true,
                        )
                      else
                        AuroraButton(
                          label: l10n.onboardingFinishAction,
                          onPressed: _completeOnboarding,
                          gradient: true,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlideData {
  final String lottieAsset;
  final String title;
  final String subtitle;

  const _OnboardingSlideData({
    required this.lottieAsset,
    required this.title,
    required this.subtitle,
  });
}

class _OnboardingSlide extends StatelessWidget {
  final _OnboardingSlideData data;

  const _OnboardingSlide({required this.data});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Lottie Animation (Hero element)
          Flexible(
            flex: 4, // Slightly larger flex to give Lottie more space
            child: Lottie.asset(
              data.lottieAsset,
              fit: BoxFit.contain,
              repeat: true,
              animate: true,
            ),
          ),
          
          const SizedBox(height: KdsSpacing.xl),

          // Text Content
          Flexible(
            flex: 3,
            child: Column(
              children: [
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: KdsTypography.headline.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KdsSpacing.md),
                Text(
                  data.subtitle,
                  textAlign: TextAlign.center,
                  style: KdsTypography.body.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.7),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  final bool isActive;

  const _PageIndicator({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive 
            ? Theme.of(context).colorScheme.primary 
            : Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
