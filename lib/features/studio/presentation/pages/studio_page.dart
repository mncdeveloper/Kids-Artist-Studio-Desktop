import 'dart:math' as math;
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';
import 'package:kids_draw_pro/app/localization/generated/app_localizations.dart';

import '../../../../app/navigation/navigation_controller.dart';
import '../../../../shared/widgets/shared_widgets.dart';
import '../../../drawing/application/state/drawing_state.dart';
import '../../../drawing/presentation/controllers/drawing_controller.dart';
import '../../../../kds/kds.dart';
import '../../../gallery/domain/entities/gallery_item.dart';
import '../../../settings/presentation/controllers/settings_controller.dart';
import '../../../settings/presentation/widgets/rate_us_dialog.dart';
import '../../application/state/studio_state.dart';
import '../controllers/studio_controller.dart';

/// Studio Dashboard (Feature-02).
///
/// Premium 2026 creative dashboard (UX-1D).
class StudioPage extends ConsumerWidget {
  const StudioPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(studioControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    // Trigger Rate Us if eligible (Feature-R1)
    // Fix: Only trigger when Studio is the active tab and with a slight delay.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final isStudioActive = ref.read(navigationControllerProvider) == AppTab.studio.index;
      if (isStudioActive && ref.read(settingsControllerProvider.notifier).isEligibleForReview) {
        // Requirement: At least 1 second gap after moving to studio page
        await Future.delayed(const Duration(seconds: 1));
        
        if (context.mounted && 
            ref.read(navigationControllerProvider) == AppTab.studio.index &&
            ref.read(settingsControllerProvider.notifier).isEligibleForReview) {
          RateUsDialog.show(context, ref);
        }
      }
    });

    return AuroraScaffold(
      bottomPadding: 80,
      body: switch (state) {
        StudioState(isLoading: true) when state.greeting == null =>
           AppLoadingView(label: l10n.studioLoading),
        StudioState(error: final failure) when failure != null && state.greeting == null =>
          AppErrorView(
            title: l10n.studioErrorTitle,
            message: failure.message,
            onRetry: () => ref.read(studioControllerProvider.notifier).load(),
          ),
        _ => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: _buildDashboard(context, ref, state, l10n),
          ),
        ),
      },
    );
  }

  Widget _buildDashboard(BuildContext context, WidgetRef ref, StudioState state, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: KdsSpacing.md, vertical: KdsSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Section
          _PremiumHeroSection(state: state, l10n: l10n),
          const SizedBox(height: KdsSpacing.xl),

          // Quick Actions
          _PremiumQuickActions(
            l10n: l10n,
            onNewDrawing: () {
              ref.read(studioControllerProvider.notifier).trackNewDrawingTap();
              ref.read(navigationControllerProvider.notifier).changeTab(AppTab.draw.index);
              // startNewSession is already handled by tab listener in DrawingPage
            },
            onLearn: () {
              ref.read(studioControllerProvider.notifier).trackLearnTap();
              ref.read(navigationControllerProvider.notifier).changeTab(AppTab.learn.index);
            },
            onColoring: () {
              context.pushNamed('coloring_gallery');
            },
          ),
          const SizedBox(height: KdsSpacing.xl),

          // Recent Work
          _PremiumRecentWork(
            l10n: l10n,
            drawings: state.recentDrawings,
            onDrawingTap: (id) async {
              ref.read(studioControllerProvider.notifier).trackRecentDrawingTap(id);
              if (id.startsWith('coloring_art_')) {
                final pageId = id.replaceFirst('coloring_art_', '');
                context.pushNamed('coloring_workspace', pathParameters: {'id': pageId});
              } else {
                // Phase 7D-5E: Trigger load BEFORE tab change to set the 'protected' state
                await ref.read(drawingControllerProvider.notifier).loadDrawing(id, DrawingNavigationOrigin.studio);
                if (context.mounted) {
                  ref.read(navigationControllerProvider.notifier).changeTab(AppTab.draw.index);
                }
              }
            },
            onViewGallery: () => ref.read(navigationControllerProvider.notifier).changeTab(AppTab.gallery.index),
            onStartDrawing: () => ref.read(navigationControllerProvider.notifier).changeTab(AppTab.draw.index),
          ),
          const SizedBox(height: 100), // Spacing for floating dock
        ],
      ),
    );
  }
}

class _PremiumHeroSection extends StatelessWidget {
  const _PremiumHeroSection({required this.state, required this.l10n});
  final StudioState state;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return _FloatingAnimation(
      child: AuroraGlassSurface(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(KdsSpacing.lg),
          decoration: BoxDecoration(
            gradient: KdsGradients.auroraHero,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.greeting?.appName ?? l10n.studioHeroTitle,
                style: KdsTypography.label.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: KdsSpacing.sm),
              Text(
                state.greeting?.message ?? l10n.studioHeroSubtitle,
                style: KdsTypography.display.copyWith(
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: KdsSpacing.md),
              Text(
                l10n.studioHeroBody,
                style: KdsTypography.body.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PremiumQuickActions extends StatelessWidget {
  const _PremiumQuickActions({
    required this.l10n,
    required this.onNewDrawing, 
    required this.onLearn,
    required this.onColoring,
  });

  final AppLocalizations l10n;
  final VoidCallback onNewDrawing;
  final VoidCallback onLearn;
  final VoidCallback onColoring;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.studioQuickActionsTitle,
          style: KdsTypography.title,
        ),
        const SizedBox(height: KdsSpacing.md),
        LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 600;

            if (!isDesktop) {
              // Maintain original 3-column row for mobile (Requirement 6)
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _ActionCard(
                        lottieAsset: 'assets/lottiefiles/draw.json',
                        title: l10n.navDraw,
                        gradient: KdsGradients.auroraSunset,
                        onTap: onNewDrawing,
                      ),
                    ),
                    const SizedBox(width: KdsSpacing.md),
                    Expanded(
                      child: _ActionCard(
                        lottieAsset: 'assets/lottiefiles/color.json',
                        title: l10n.navColoring,
                        gradient: KdsGradients.auroraPurple,
                        onTap: onColoring,
                      ),
                    ),
                    const SizedBox(width: KdsSpacing.md),
                    Expanded(
                      child: _ActionCard(
                        lottieAsset: 'assets/lottiefiles/learn.json',
                        title: l10n.navLearn,
                        gradient: KdsGradients.auroraOcean,
                        onTap: onLearn,
                      ),
                    ),
                  ],
                ),
              );
            }

            return GridView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 320,
                mainAxisSpacing: KdsSpacing.md,
                crossAxisSpacing: KdsSpacing.md,
                childAspectRatio: 1.8,
              ),
              children: [
                _ActionCard(
                  lottieAsset: 'assets/lottiefiles/draw.json',
                  title: l10n.navDraw,
                  gradient: KdsGradients.auroraSunset,
                  onTap: onNewDrawing,
                ),
                _ActionCard(
                  lottieAsset: 'assets/lottiefiles/color.json',
                  title: l10n.navColoring,
                  gradient: KdsGradients.auroraPurple,
                  onTap: onColoring,
                ),
                _ActionCard(
                  lottieAsset: 'assets/lottiefiles/learn.json',
                  title: l10n.navLearn,
                  gradient: KdsGradients.auroraOcean,
                  onTap: onLearn,
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.lottieAsset,
    required this.title,
    required this.gradient,
    required this.onTap,
  });

  final String lottieAsset;
  final String title;
  final LinearGradient gradient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return _PressAnimation(
      onTap: onTap,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                gradient: gradient,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: gradient.colors.first.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: RepaintBoundary(
                  child: Lottie.asset(
                    lottieAsset,
                    fit: BoxFit.contain,
                    repeat: true,
                    animate: true,
                  ),
                ),
              ),
            ),
            const SizedBox(height: KdsSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: KdsTypography.label.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumRecentWork extends StatelessWidget {
  const _PremiumRecentWork({
    required this.l10n,
    required this.drawings,
    required this.onDrawingTap,
    required this.onViewGallery,
    required this.onStartDrawing,
  });

  final AppLocalizations l10n;
  final List<GalleryItem> drawings;
  final ValueChanged<String> onDrawingTap;
  final VoidCallback onViewGallery;
  final VoidCallback onStartDrawing;

  @override
  Widget build(BuildContext context) {
    if (drawings.isEmpty) {
      return _EmptyStudioState(l10n: l10n, onStartDrawing: onStartDrawing);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.studioRecentWorkTitle, 
                style: KdsTypography.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: KdsSpacing.sm),
            TextButton(
              onPressed: onViewGallery,
              child: Text(l10n.studioViewGallery),
            ),
          ],
        ),
        const SizedBox(height: KdsSpacing.md),
        SizedBox(
          height: 180,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            itemCount: drawings.length,
            separatorBuilder: (_, __) => const SizedBox(width: KdsSpacing.md),
            itemBuilder: (context, index) {
              final item = drawings[index];
              return _PolaroidDrawingCard(
                item: item,
                onTap: () => onDrawingTap(item.artworkId),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PolaroidDrawingCard extends StatelessWidget {
  const _PolaroidDrawingCard({required this.item, required this.onTap});

  final GalleryItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return _PressAnimation(
      onTap: onTap,
      child: AuroraGlassSurface(
        padding: const EdgeInsets.all(KdsSpacing.xs),
        child: Container(
          width: 150,
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(KdsSpacing.xs),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: item.thumbnailPath.isNotEmpty
                        ? _buildThumbnail(context, item.thumbnailPath, colorScheme)
                        : _buildPlaceholder(context, colorScheme),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(KdsSpacing.sm, 0, KdsSpacing.sm, KdsSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: KdsTypography.label.copyWith(
                        fontSize: 12,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    Text(
                      DateFormat.yMMMd().format(item.updatedAt),
                      style: KdsTypography.caption.copyWith(
                        fontSize: 10, 
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThumbnail(BuildContext context, String path, ColorScheme colorScheme) {
    if (path.startsWith('data:image/png;base64,')) {
      try {
        final base64String = path.split(',')[1];
        final bytes = base64Decode(base64String);
        return Image.memory(
          bytes, 
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => _buildPlaceholder(context, colorScheme),
        );
      } catch (_) {
        return _buildPlaceholder(context, colorScheme);
      }
    }
    return Image.asset(
      path, 
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => _buildPlaceholder(context, colorScheme),
    );
  }

  Widget _buildPlaceholder(BuildContext context, ColorScheme colorScheme) {
    return Center(
      child: Icon(
        Icons.image_outlined, 
        size: 40, 
        color: colorScheme.primary.withValues(alpha: 0.2),
      ),
    );
  }
}

class _EmptyStudioState extends StatelessWidget {
  const _EmptyStudioState({required this.l10n, required this.onStartDrawing});

  final AppLocalizations l10n;
  final VoidCallback onStartDrawing;

  @override
  Widget build(BuildContext context) {
    return AuroraGlassSurface(
      padding: const EdgeInsets.symmetric(vertical: KdsSpacing.xxl, horizontal: KdsSpacing.xl),
      child: Column(
        children: [
          SizedBox(
            height: 160,
            width: 160,
            child: RepaintBoundary(
              child: Lottie.asset(
                'assets/lottiefiles/child_drawing.json',
                repeat: true,
                animate: true,
              ),
            ),
          ),
          const SizedBox(height: KdsSpacing.lg),
          Text(l10n.studioEmptyStateTitle, style: KdsTypography.title),
          const SizedBox(height: KdsSpacing.xs),
          Text(
            l10n.studioEmptyStateSubtitle,
            textAlign: TextAlign.center,
            style: KdsTypography.body.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: KdsSpacing.xl),
          AuroraButton(
            label: l10n.studioStartDrawing,
            onPressed: onStartDrawing,
            gradient: true,
          ),
        ],
      ),
    );
  }
}

class _FloatingAnimation extends StatefulWidget {
  const _FloatingAnimation({required this.child});
  final Widget child;

  @override
  State<_FloatingAnimation> createState() => _FloatingAnimationState();
}

class _FloatingAnimationState extends State<_FloatingAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, 8 * math.sin(_ctrl.value * 2 * math.pi)),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _PressAnimation extends StatefulWidget {
  const _PressAnimation({required this.child, required this.onTap});
  final Widget child;
  final VoidCallback onTap;

  @override
  State<_PressAnimation> createState() => _PressAnimationState();
}

class _PressAnimationState extends State<_PressAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 150),
  );
  late final Animation<double> _scale = Tween<double>(begin: 1.0, end: 0.95).animate(
    CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}



